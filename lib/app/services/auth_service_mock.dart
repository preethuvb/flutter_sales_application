import 'package:get/get.dart';
import '../models/user_model.dart';

class AuthService extends GetxService {
  static AuthService get to => Get.find();
  
  final Rx<UserModel?> userModel = Rx<UserModel?>(null);
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Mock initialization - no Firebase needed
    userModel.value = null;
  }

  Future<UserModel?> signInWithEmailAndPassword(String email, String password) async {
    try {
      isLoading.value = true;
      
      // Mock authentication - accept any email/password for testing
      await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
      
      final user = UserModel(
        id: 'mock_user_${email.hashCode}',
        email: email,
        name: 'Test User',
        credits: 1000,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      userModel.value = user;
      return user;
    } catch (e) {
      Get.snackbar('Error', 'Mock sign in failed: ${e.toString()}');
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  Future<UserModel?> signUpWithEmailAndPassword(String email, String password, String name) async {
    try {
      isLoading.value = true;
      
      // Mock registration - create user without Firebase
      await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
      
      final user = UserModel(
        id: 'mock_user_${email.hashCode}',
        email: email,
        name: name,
        credits: 1000,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      userModel.value = user;
      return user;
    } catch (e) {
      Get.snackbar('Error', 'Mock sign up failed: ${e.toString()}');
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  Future<UserModel?> signInWithGoogle() async {
    try {
      isLoading.value = true;
      
      // Mock Google sign-in
      await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
      
      final user = UserModel(
        id: 'mock_google_user',
        email: 'mockuser@gmail.com',
        name: 'Mock Google User',
        avatarUrl: 'https://via.placeholder.com/150',
        credits: 1000,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      userModel.value = user;
      return user;
    } catch (e) {
      Get.snackbar('Error', 'Mock Google sign in failed: ${e.toString()}');
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    try {
      // Mock sign out
      await Future.delayed(const Duration(milliseconds: 500));
      userModel.value = null;
    } catch (e) {
      Get.snackbar('Error', 'Mock sign out failed: ${e.toString()}');
    }
  }

  Future<void> updateUserCredits(int credits) async {
    if (userModel.value == null) return;
    
    try {
      final newCredits = userModel.value!.credits + credits;
      userModel.value = userModel.value!.copyWith(credits: newCredits);
      Get.snackbar('Success', 'Credits updated successfully');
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
        userModel.value = userModel.value!.copyWith(followedTeams: followedTeams);
        Get.snackbar('Success', 'Team followed successfully');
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
      userModel.value = userModel.value!.copyWith(followedTeams: followedTeams);
      Get.snackbar('Success', 'Team unfollowed successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to unfollow team: ${e.toString()}');
    }
  }
}