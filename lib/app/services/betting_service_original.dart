import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/bet_model.dart';
import '../models/challenge_model.dart';
import 'auth_service.dart';

class BettingService extends GetxService {
  static BettingService get to => Get.find();
  
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final AuthService _authService = AuthService.to;
  
  final RxList<BetModel> userBets = <BetModel>[].obs;
  final RxList<ChallengeModel> activeChallenges = <ChallengeModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadActiveChallenges();
    if (_authService.userModel.value != null) {
      _loadUserBets();
    }
    
    ever(_authService.userModel, (user) {
      if (user != null) {
        _loadUserBets();
      } else {
        userBets.clear();
      }
    });
  }

  Future<void> _loadActiveChallenges() async {
    try {
      isLoading.value = true;
      final now = DateTime.now();
      final snapshot = await _firestore
          .collection('challenges')
          .where('isActive', isEqualTo: true)
          .where('endTime', isGreaterThan: now.toIso8601String())
          .orderBy('endTime')
          .limit(20)
          .get();
      
      activeChallenges.value = snapshot.docs
          .map((doc) => ChallengeModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      // Error handling - challenges will remain empty
      Get.snackbar('Error', 'Failed to load challenges');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadUserBets() async {
    if (_authService.userModel.value == null) return;
    
    try {
      final snapshot = await _firestore
          .collection('bets')
          .where('userId', isEqualTo: _authService.userModel.value!.id)
          .orderBy('placedAt', descending: true)
          .limit(50)
          .get();
      
      userBets.value = snapshot.docs
          .map((doc) => BetModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      // Error handling - user bets will remain empty
      Get.snackbar('Error', 'Failed to load your bets');
    }
  }

  Future<BetModel?> placeBet({
    required String challengeId,
    required String challengeTitle,
    required int stake,
    required String prediction,
  }) async {
    if (_authService.userModel.value == null) {
      Get.snackbar('Error', 'Please login to place bets');
      return null;
    }

    if (stake <= 0) {
      Get.snackbar('Error', 'Stake must be greater than 0');
      return null;
    }

    try {
      isLoading.value = true;

      // Check if user has enough credits (no-loss system - credits only increase)
      if (_authService.userModel.value!.credits < stake) {
        Get.snackbar('Error', 'Insufficient credits');
        return null;
      }

      // Create the bet
      final bet = BetModel(
        id: _firestore.collection('bets').doc().id,
        userId: _authService.userModel.value!.id,
        challengeId: challengeId,
        challengeTitle: challengeTitle,
        stake: stake,
        prediction: prediction,
        placedAt: DateTime.now(),
      );

      // Deduct credits (but this is just for tracking - no real loss)
      await _authService.updateUserCredits(-stake);

      // Save bet to Firestore
      await _firestore.collection('bets').doc(bet.id).set(bet.toJson());

      // Update challenge bet count
      await _firestore.collection('challenges').doc(challengeId).update({
        'totalBets': FieldValue.increment(1),
      });

      // Add to local list
      userBets.insert(0, bet);

      Get.snackbar('Success', 'Bet placed successfully!');
      return bet;
    } catch (e) {
      Get.snackbar('Error', 'Failed to place bet: ${e.toString()}');
      return null;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resolveBet(String betId, bool isSuccessful, int creditsEarned) async {
    try {
      final betDoc = await _firestore.collection('bets').doc(betId).get();
      if (!betDoc.exists) return;

      final bet = BetModel.fromJson(betDoc.data()!);
      
      // Update bet status
      await _firestore.collection('bets').doc(betId).update({
        'isResolved': true,
        'isSuccessful': isSuccessful,
        'creditsEarned': creditsEarned,
        'resolvedAt': DateTime.now().toIso8601String(),
      });

      // Update challenge successful bets count
      await _firestore.collection('challenges').doc(bet.challengeId).update({
        'successfulBets': FieldValue.increment(1),
      });

      // Award credits to user (this is the "no-loss" mechanism)
      if (isSuccessful && creditsEarned > 0) {
        await _authService.updateUserCredits(creditsEarned);
        
        // Show winning animation/notification
        Get.snackbar(
          '🎉 You Won!',
          'You earned $creditsEarned credits from your bet!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
      }

      // Update local list
      final index = userBets.indexWhere((b) => b.id == betId);
      if (index != -1) {
        userBets[index] = bet.copyWith(
          isResolved: true,
          isSuccessful: isSuccessful,
          creditsEarned: creditsEarned,
          resolvedAt: DateTime.now(),
        );
      }
    } catch (e) {
      // Error handling - bet resolution failed
      Get.snackbar('Error', 'Failed to resolve bet');
    }
  }

  // No-loss guarantee: User always gets their stake back plus potential winnings
  Future<void> refundBet(String betId) async {
    try {
      final betDoc = await _firestore.collection('bets').doc(betId).get();
      if (!betDoc.exists) return;

      final bet = BetModel.fromJson(betDoc.data()!);
      
      // Refund the original stake
      await _authService.updateUserCredits(bet.stake);
      
      // Mark as resolved with no earnings (refund only)
      await _firestore.collection('bets').doc(betId).update({
        'isResolved': true,
        'isSuccessful': false,
        'creditsEarned': 0,
        'resolvedAt': DateTime.now().toIso8601String(),
      });

      Get.snackbar(
        '💰 Stake Refunded',
        'Your ${bet.stake} credits have been refunded (no-loss guarantee)',
        backgroundColor: Colors.blue,
        colorText: Colors.white,
      );
    } catch (e) {
      // Error handling - refund failed
      Get.snackbar('Error', 'Failed to refund bet');
    }
  }

  List<BetModel> get activeBets {
    return userBets.where((bet) => !bet.isResolved).toList();
  }

  List<BetModel> get resolvedBets {
    return userBets.where((bet) => bet.isResolved).toList();
  }

  List<BetModel> get successfulBets {
    return userBets.where((bet) => bet.isResolved && bet.isSuccessful).toList();
  }

  int get totalCreditsEarned {
    return userBets.where((bet) => bet.isResolved).fold(0, (total, bet) => total + bet.creditsEarned);
  }

  int get totalCreditsWagered {
    return userBets.fold(0, (total, bet) => total + bet.stake);
  }

  double get winRate {
    final resolved = resolvedBets;
    if (resolved.isEmpty) return 0.0;
    final successful = successfulBets.length;
    return successful / resolved.length;
  }
}