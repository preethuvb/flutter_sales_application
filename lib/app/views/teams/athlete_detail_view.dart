import 'package:flutter/material.dart';

class AthleteDetailView extends StatelessWidget {
  const AthleteDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Athlete Detail'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text('Athlete Detail View - Coming Soon!'),
      ),
    );
  }
}