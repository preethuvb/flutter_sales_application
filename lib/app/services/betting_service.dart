import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/bet_model.dart';
import '../models/challenge_model.dart';
import 'auth_service.dart';

class BettingService extends GetxService {
  static BettingService get to => Get.find();
  
  final AuthService _authService = AuthService.to;
  
  final RxList<BetModel> userBets = <BetModel>[].obs;
  final RxList<ChallengeModel> activeChallenges = <ChallengeModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadMockData();
    
    ever(_authService.userModel, (user) {
      if (user != null) {
        // User logged in, keep mock data
      } else {
        userBets.clear();
      }
    });
  }

  void _loadMockData() {
    // Mock challenges
    activeChallenges.value = [
      ChallengeModel(
        id: 'challenge1',
        title: 'Q4 Sales Target',
        description: 'Achieve quarterly sales target',
        type: 'sales',
        targetId: 'team1',
        targetName: 'Sales Team A',
        targetValue: 100000,
        targetMetric: 'USD',
        startTime: DateTime.now().subtract(const Duration(days: 7)),
        endTime: DateTime.now().add(const Duration(days: 7)),
        isActive: true,
        totalBets: 15,
        successfulBets: 8,
        createdAt: DateTime.now().subtract(const Duration(days: 8)),
      ),
      ChallengeModel(
        id: 'challenge2',
        title: 'Customer Acquisition',
        description: 'Acquire new customers this month',
        type: 'performance',
        targetId: 'team2',
        targetName: 'Marketing Team',
        targetValue: 50,
        targetMetric: 'customers',
        startTime: DateTime.now().subtract(const Duration(days: 3)),
        endTime: DateTime.now().add(const Duration(days: 25)),
        isActive: true,
        totalBets: 23,
        successfulBets: 12,
        createdAt: DateTime.now().subtract(const Duration(days: 4)),
      ),
      ChallengeModel(
        id: 'challenge3',
        title: 'Lead Conversion Rate',
        description: 'Improve lead conversion percentage',
        type: 'target',
        targetId: 'team3',
        targetName: 'Sales Team B',
        targetValue: 25,
        targetMetric: '%',
        startTime: DateTime.now().subtract(const Duration(days: 1)),
        endTime: DateTime.now().add(const Duration(days: 14)),
        isActive: true,
        totalBets: 18,
        successfulBets: 7,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
    ];

    // Mock user bets if logged in
    if (_authService.userModel.value != null) {
      userBets.value = [
        BetModel(
          id: 'bet1',
          userId: _authService.userModel.value!.id,
          challengeId: 'challenge1',
          challengeTitle: 'Q4 Sales Target',
          stake: 50,
          prediction: 'Will exceed 100000 USD',
          placedAt: DateTime.now().subtract(const Duration(days: 2)),
          isResolved: false,
        ),
        BetModel(
          id: 'bet2',
          userId: _authService.userModel.value!.id,
          challengeId: 'challenge2',
          challengeTitle: 'Customer Acquisition',
          stake: 25,
          prediction: 'Will achieve 50 customers',
          placedAt: DateTime.now().subtract(const Duration(days: 1)),
          isResolved: true,
          isSuccessful: true,
          creditsEarned: 75,
          resolvedAt: DateTime.now().subtract(const Duration(hours: 2)),
        ),
      ];
    }
  }

  Future<void> _loadActiveChallenges() async {
    try {
      isLoading.value = true;
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 500));
      _loadMockData();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load challenges');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadUserBets() async {
    if (_authService.userModel.value == null) return;
    
    try {
      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 300));
      _loadMockData();
    } catch (e) {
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

      // Check if user has enough credits
      if (_authService.userModel.value!.credits < stake) {
        Get.snackbar('Error', 'Insufficient credits');
        return null;
      }

      // Create the bet
      final bet = BetModel(
        id: 'bet_${DateTime.now().millisecondsSinceEpoch}',
        userId: _authService.userModel.value!.id,
        challengeId: challengeId,
        challengeTitle: challengeTitle,
        stake: stake,
        prediction: prediction,
        placedAt: DateTime.now(),
      );

      // Deduct credits
      await _authService.updateUserCredits(-stake);

      // Update challenge bet count
      final challengeIndex = activeChallenges.indexWhere((c) => c.id == challengeId);
      if (challengeIndex != -1) {
        final oldChallenge = activeChallenges[challengeIndex];
        activeChallenges[challengeIndex] = ChallengeModel(
          id: oldChallenge.id,
          title: oldChallenge.title,
          description: oldChallenge.description,
          type: oldChallenge.type,
          targetId: oldChallenge.targetId,
          targetName: oldChallenge.targetName,
          targetValue: oldChallenge.targetValue,
          targetMetric: oldChallenge.targetMetric,
          startTime: oldChallenge.startTime,
          endTime: oldChallenge.endTime,
          totalBets: oldChallenge.totalBets + 1,
          successfulBets: oldChallenge.successfulBets,
          isActive: oldChallenge.isActive,
          isCompleted: oldChallenge.isCompleted,
          createdAt: oldChallenge.createdAt,
        );
      }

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
      final betIndex = userBets.indexWhere((b) => b.id == betId);
      if (betIndex == -1) return;

      final bet = userBets[betIndex];
      
      // Update challenge successful bets count
      final challengeIndex = activeChallenges.indexWhere((c) => c.id == bet.challengeId);
      if (challengeIndex != -1) {
        final oldChallenge = activeChallenges[challengeIndex];
        activeChallenges[challengeIndex] = ChallengeModel(
          id: oldChallenge.id,
          title: oldChallenge.title,
          description: oldChallenge.description,
          type: oldChallenge.type,
          targetId: oldChallenge.targetId,
          targetName: oldChallenge.targetName,
          targetValue: oldChallenge.targetValue,
          targetMetric: oldChallenge.targetMetric,
          startTime: oldChallenge.startTime,
          endTime: oldChallenge.endTime,
          totalBets: oldChallenge.totalBets,
          successfulBets: oldChallenge.successfulBets + 1,
          isActive: oldChallenge.isActive,
          isCompleted: oldChallenge.isCompleted,
          createdAt: oldChallenge.createdAt,
        );
      }

      // Award credits to user
      if (isSuccessful && creditsEarned > 0) {
        await _authService.updateUserCredits(creditsEarned);
        
        // Show winning notification
        Get.snackbar(
          '🎉 You Won!',
          'You earned $creditsEarned credits from your bet!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
      }

      // Update local list
      userBets[betIndex] = bet.copyWith(
        isResolved: true,
        isSuccessful: isSuccessful,
        creditsEarned: creditsEarned,
        resolvedAt: DateTime.now(),
      );
    } catch (e) {
      Get.snackbar('Error', 'Failed to resolve bet');
    }
  }

  // No-loss guarantee: User always gets their stake back plus potential winnings
  Future<void> refundBet(String betId) async {
    try {
      final betIndex = userBets.indexWhere((b) => b.id == betId);
      if (betIndex == -1) return;

      final bet = userBets[betIndex];
      
      // Refund the original stake
      await _authService.updateUserCredits(bet.stake);
      
      // Mark as resolved with no earnings (refund only)
      userBets[betIndex] = bet.copyWith(
        isResolved: true,
        isSuccessful: false,
        creditsEarned: 0,
        resolvedAt: DateTime.now(),
      );

      Get.snackbar('Bet Refunded', 'Your ${bet.stake} credits have been returned');
    } catch (e) {
      Get.snackbar('Error', 'Failed to refund bet');
    }
  }

  // Getters for filtered bet lists
  List<BetModel> get activeBets => userBets.where((bet) => !bet.isResolved).toList();
  List<BetModel> get resolvedBets => userBets.where((bet) => bet.isResolved).toList();
}