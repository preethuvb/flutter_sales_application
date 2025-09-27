import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/bet_model.dart';
import '../models/challenge_model.dart';
import '../services/betting_service.dart';
import '../services/auth_service.dart';

class BettingController extends GetxController {
  static BettingController get to => Get.find();
  
  final BettingService _bettingService = BettingService.to;
  final AuthService _authService = AuthService.to;
  
  
  final Rx<ChallengeModel?> selectedChallenge = Rx<ChallengeModel?>(null);
  final RxInt selectedStake = 10.obs;
  final RxString selectedPrediction = ''.obs;
  final RxBool isPlacingBet = false.obs;

  List<ChallengeModel> get activeChallenges => _bettingService.activeChallenges;
  List<BetModel> get userBets => _bettingService.userBets;
  List<BetModel> get activeBets => _bettingService.activeBets;
  List<BetModel> get resolvedBets => _bettingService.resolvedBets;
  
  bool get isLoading => _bettingService.isLoading.value;
  int get userCredits => _authService.userModel.value?.credits ?? 0;

  // onInit() is inherited from GetxController

  void selectChallenge(ChallengeModel challenge) {
    selectedChallenge.value = challenge;
    selectedPrediction.value = '';
    selectedStake.value = 10;
  }

  void setStake(int stake) {
    selectedStake.value = stake;
  }

  void setPrediction(String prediction) {
    selectedPrediction.value = prediction;
  }

  Future<void> placeBet() async {
    if (selectedChallenge.value == null || selectedPrediction.value.isEmpty) {
      Get.snackbar('Error', 'Please select a prediction');
      return;
    }

    if (selectedStake.value <= 0) {
      Get.snackbar('Error', 'Please select a valid stake amount');
      return;
    }

    if (userCredits < selectedStake.value) {
      Get.snackbar('Error', 'Insufficient credits');
      return;
    }

    isPlacingBet.value = true;

    try {
      final bet = await _bettingService.placeBet(
        challengeId: selectedChallenge.value!.id,
        challengeTitle: selectedChallenge.value!.title,
        stake: selectedStake.value,
        prediction: selectedPrediction.value,
      );

      if (bet != null) {
        // Reset form
        selectedChallenge.value = null;
        selectedPrediction.value = '';
        selectedStake.value = 10;
        
        // Navigate to bets tab to show the new bet
        Get.back();
      }
    } finally {
      isPlacingBet.value = false;
    }
  }

  List<int> getAvailableStakes() {
    return [10, 25, 50, 100, 250, 500];
  }

  bool canAffordStake(int stake) {
    return userCredits >= stake;
  }

  String getPredictionForChallenge(ChallengeModel challenge) {
    // Generate appropriate predictions based on challenge type
    switch (challenge.type.toLowerCase()) {
      case 'sales':
        return 'Will exceed ${challenge.targetValue} ${challenge.targetMetric}';
      case 'performance':
        return 'Will achieve ${challenge.targetValue} ${challenge.targetMetric}';
      case 'target':
        return 'Will reach ${challenge.targetValue} ${challenge.targetMetric}';
      default:
        return 'Will succeed in ${challenge.targetMetric}';
    }
  }

  String getChallengeStatus(ChallengeModel challenge) {
    if (challenge.isUpcoming) {
      return 'Starting Soon';
    } else if (challenge.isOngoing) {
      return 'Live Now';
    } else if (challenge.isExpired) {
      return 'Completed';
    } else {
      return 'Active';
    }
  }

  Color getChallengeStatusColor(ChallengeModel challenge) {
    if (challenge.isUpcoming) {
      return Colors.orange;
    } else if (challenge.isOngoing) {
      return Colors.green;
    } else if (challenge.isExpired) {
      return Colors.grey;
    } else {
      return Colors.blue;
    }
  }

  String formatTimeRemaining(ChallengeModel challenge) {
    if (challenge.isExpired) return 'Completed';
    
    final now = DateTime.now();
    final endTime = challenge.endTime;
    final duration = endTime.difference(now);
    
    if (duration.isNegative) return 'Completed';
    
    if (duration.inDays > 0) {
      return '${duration.inDays}d ${duration.inHours % 24}h';
    } else if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes % 60}m';
    } else {
      return '${duration.inMinutes}m';
    }
  }

  List<BetModel> getBetsForChallenge(String challengeId) {
    return userBets.where((bet) => bet.challengeId == challengeId).toList();
  }

  bool hasUserBetOnChallenge(String challengeId) {
    return userBets.any((bet) => bet.challengeId == challengeId && !bet.isResolved);
  }

  BetModel? getUserBetForChallenge(String challengeId) {
    try {
      return userBets.firstWhere(
        (bet) => bet.challengeId == challengeId && !bet.isResolved,
      );
    } catch (e) {
      return null;
    }
  }
}