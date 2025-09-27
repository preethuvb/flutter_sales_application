import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_sales_application/app/controllers/betting_controller.dart';
import 'package:flutter_sales_application/app/models/challenge_model.dart';
import 'package:flutter_sales_application/app/widgets/betting_widgets.dart';

class BettingView extends GetView<BettingController> {
  const BettingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sales Bets'),
        centerTitle: true,
        actions: [
          Obx(() => Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.monetization_on, color: Colors.white, size: 16),
                const SizedBox(width: 4),
                Text(
                  '${controller.userCredits}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
      body: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            Container(
              color: Theme.of(context).scaffoldBackgroundColor,
              child: const TabBar(
                tabs: [
                  Tab(text: 'Active Challenges'),
                  Tab(text: 'My Active Bets'),
                  Tab(text: 'Bet History'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildActiveChallengesTab(),
                  _buildActiveBetsTab(),
                  _buildBetHistoryTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveChallengesTab() {
    return Obx(() {
      if (controller.isLoading) {
        return const Center(child: CircularProgressIndicator());
      }

      final challenges = controller.activeChallenges;
      if (challenges.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.emoji_events,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                'No active challenges',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Check back soon for new challenges!',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: challenges.length,
        itemBuilder: (context, index) {
          final challenge = challenges[index];
          return ChallengeCard(
            challenge: challenge,
            onTap: () => _showBetDialog(context, challenge),
            userBet: controller.getUserBetForChallenge(challenge.id),
          );
        },
      );
    });
  }

  Widget _buildActiveBetsTab() {
    return Obx(() {
      final activeBets = controller.activeBets;
      if (activeBets.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.hourglass_empty,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                'No active bets',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Place a bet to see it here!',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: activeBets.length,
        itemBuilder: (context, index) {
          final bet = activeBets[index];
          return BetCard(bet: bet, isActive: true);
        },
      );
    });
  }

  Widget _buildBetHistoryTab() {
    return Obx(() {
      final resolvedBets = controller.resolvedBets;
      if (resolvedBets.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.history,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                'No bet history',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your completed bets will appear here',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: resolvedBets.length,
        itemBuilder: (context, index) {
          final bet = resolvedBets[index];
          return BetCard(bet: bet, isActive: false);
        },
      );
    });
  }

  void _showBetDialog(BuildContext context, ChallengeModel challenge) {
    if (controller.hasUserBetOnChallenge(challenge.id)) {
      Get.snackbar('Info', 'You have already placed a bet on this challenge');
      return;
    }

    controller.selectChallenge(challenge);
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: const BetPlacementDialog(),
      ),
    );
  }
}