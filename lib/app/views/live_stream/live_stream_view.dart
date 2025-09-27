import 'package:flutter/material.dart';

class LiveStreamView extends StatelessWidget {
  const LiveStreamView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Stream'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text('Live Stream View - Coming Soon!'),
      ),
    );
  }
}