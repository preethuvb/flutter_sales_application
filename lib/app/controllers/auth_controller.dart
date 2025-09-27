import 'package:flutter/material.dart';
import 'package:flutter_sales_application/app/models/user_model.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
static AuthController get to => Get.put(AuthController());
  
  final AuthService _authService = AuthService.to;
  
  final RxBool isLoading = false.obs;
  final RxBool isOnboardingCompleted = false.obs;
  
  // Text controllers for form inputs
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    _checkOnboardingStatus();
  }

  void _checkOnboardingStatus() {
    // Check if onboarding has been completed
    final completed = GetStorage().read('onboarding_completed') ?? false;
    isOnboardingCompleted.value = completed;
  }

  void setOnboardingCompleted() {
    isOnboardingCompleted.value = true;
    // Save to shared preferences in a real app
    GetStorage().write('onboarding_completed', true);
  }

  Future<void> loginWithEmail(String email, String password) async {
    try {
      isLoading.value = true;
      final user = await _authService.signInWithEmailAndPassword(email, password);
      if (user != null) {
        Get.offAllNamed('/home');
      }
    } catch (e) {
      Get.snackbar('Login Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> registerWithEmail(String email, String password, String name) async {
    try {
      isLoading.value = true;
      final user = await _authService.signUpWithEmailAndPassword(email, password, name);
      if (user != null) {
        Get.offAllNamed('/home');
      }
    } catch (e) {
      Get.snackbar('Registration Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loginWithGoogle() async {
    try {
      isLoading.value = true;
      final user = await _authService.signInWithGoogle();
      if (user != null) {
        Get.offAllNamed('/home');
      }
    } catch (e) {
      Get.snackbar('Google Login Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      isLoading.value = true;
      await _authService.signOut();
      Get.offAllNamed('/login');
    } catch (e) {
      Get.snackbar('Logout Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  bool get isLoggedIn => _authService.userModel.value != null;
  String? get currentUserId => _authService.userModel.value?.id;

  // get userModel => null;
var userModel = Rxn<UserModel>(); }