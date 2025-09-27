import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../models/user_model.dart';

class AuthService extends GetxService {
  static AuthService get to => Get.find();
  
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  
  final Rx<User?> firebaseUser = Rx<User?>(null);
  final Rx<UserModel?> userModel = Rx<UserModel?>(null);
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    firebaseUser.bindStream(_auth.authStateChanges());
    ever(firebaseUser, _handleAuthStateChanged);
  }

  void _handleAuthStateChanged(User? user) async {
    if (user != null) {
      await _loadUserData(user.uid);
    } else {
      userModel.value = null;
    }
  }

  Future<void> _loadUserData(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        userModel.value = UserModel.fromJson(doc.data()!);
      }
    } catch (e) {
      // Error loading user data - userModel will remain null
      Get.snackbar('Error', 'Failed to load user data');
    }
  }

  Future<UserModel?> signInWithEmailAndPassword(String email, String password) async {
    try {
      isLoading.value = true;
      final UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (userCredential.user != null) {
        await _loadUserData(userCredential.user!.uid);
        return userModel.value;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to sign in: ${e.toString()}');
      rethrow;
    } finally {
      isLoading.value = false;
    }
    return null;
  }

  Future<UserModel?> signUpWithEmailAndPassword(String email, String password, String name) async {
    try {
      isLoading.value = true;
      final UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (userCredential.user != null) {
        final user = UserModel(
          id: userCredential.user!.uid,
          email: email,
          name: name,
          credits: 1000,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        
        await _firestore.collection('users').doc(user.id).set(user.toJson());
        userModel.value = user;
        return user;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to sign up: ${e.toString()}');
      rethrow;
    } finally {
      isLoading.value = false;
    }
    return null;
  }

  Future<UserModel?> signInWithGoogle() async {
    try {
      isLoading.value = true;
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential = await _auth.signInWithCredential(credential);
      
      if (userCredential.user != null) {
        final userDoc = await _firestore.collection('users').doc(userCredential.user!.uid).get();
        
        if (!userDoc.exists) {
          final user = UserModel(
            id: userCredential.user!.uid,
            email: userCredential.user!.email ?? '',
            name: userCredential.user!.displayName ?? 'User',
            avatarUrl: userCredential.user!.photoURL,
            credits: 1000,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          );
          
          await _firestore.collection('users').doc(user.id).set(user.toJson());
          userModel.value = user;
        } else {
          await _loadUserData(userCredential.user!.uid);
        }
        
        return userModel.value;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to sign in with Google: ${e.toString()}');
      rethrow;
    } finally {
      isLoading.value = false;
    }
    return null;
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
      await _googleSignIn.signOut();
      userModel.value = null;
    } catch (e) {
      Get.snackbar('Error', 'Failed to sign out: ${e.toString()}');
    }
  }

  Future<void> updateUserCredits(int credits) async {
    if (userModel.value == null) return;
    
    try {
      final newCredits = userModel.value!.credits + credits;
      await _firestore.collection('users').doc(userModel.value!.id).update({
        'credits': newCredits,
        'updatedAt': DateTime.now().toIso8601String(),
      });
      
      userModel.value = userModel.value!.copyWith(credits: newCredits);
    } catch (e) {
      Get.snackbar('Error', 'Failed to update credits: ${e.toString()}');
    }
  }

  Future<void> followTeam(String teamId) async {
    if (userModel.value == null) return;
    
    try {
      final followedTeams = List<String>.from(userModel.value!.followedTeams);
      if (!followedTeams.contains(teamId)) {
        followedTeams.add(teamId);
        await _firestore.collection('users').doc(userModel.value!.id).update({
          'followedTeams': followedTeams,
          'updatedAt': DateTime.now().toIso8601String(),
        });
        userModel.value = userModel.value!.copyWith(followedTeams: followedTeams);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to follow team: ${e.toString()}');
    }
  }

  Future<void> unfollowTeam(String teamId) async {
    if (userModel.value == null) return;
    
    try {
      final followedTeams = List<String>.from(userModel.value!.followedTeams);
      followedTeams.remove(teamId);
      await _firestore.collection('users').doc(userModel.value!.id).update({
        'followedTeams': followedTeams,
        'updatedAt': DateTime.now().toIso8601String(),
      });
      userModel.value = userModel.value!.copyWith(followedTeams: followedTeams);
    } catch (e) {
      Get.snackbar('Error', 'Failed to unfollow team: ${e.toString()}');
    }
  }

  Future<void> followAthlete(String athleteId) async {
    if (userModel.value == null) return;
    
    try {
      final followedAthletes = List<String>.from(userModel.value!.followedAthletes);
      if (!followedAthletes.contains(athleteId)) {
        followedAthletes.add(athleteId);
        await _firestore.collection('users').doc(userModel.value!.id).update({
          'followedAthletes': followedAthletes,
          'updatedAt': DateTime.now().toIso8601String(),
        });
        userModel.value = userModel.value!.copyWith(followedAthletes: followedAthletes);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to follow athlete: ${e.toString()}');
    }
  }

  Future<void> unfollowAthlete(String athleteId) async {
    if (userModel.value == null) return;
    
    try {
      final followedAthletes = List<String>.from(userModel.value!.followedAthletes);
      followedAthletes.remove(athleteId);
      await _firestore.collection('users').doc(userModel.value!.id).update({
        'followedAthletes': followedAthletes,
        'updatedAt': DateTime.now().toIso8601String(),
      });
      userModel.value = userModel.value!.copyWith(followedAthletes: followedAthletes);
    } catch (e) {
      Get.snackbar('Error', 'Failed to unfollow athlete: ${e.toString()}');
    }
  }

  bool isFollowingTeam(String teamId) {
    return userModel.value?.followedTeams.contains(teamId) ?? false;
  }

  bool isFollowingAthlete(String athleteId) {
    return userModel.value?.followedAthletes.contains(athleteId) ?? false;
  }
}