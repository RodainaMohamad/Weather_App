import 'package:flutter/material.dart';

class RainAnimation extends StatefulWidget {
  const RainAnimation({super.key});

  @override
  State<RainAnimation> createState() => _RainAnimationState();
}

class _RainAnimationState extends State<RainAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _dropFall;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _dropFall = Tween<double>(begin: 100, end: 500).animate(
      CurvedAnimation(parent: _controller, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _drop(double xPosition) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Positioned(
          top: _dropFall.value,
          left: xPosition,
          child: Container(
            width: 4,
            height: 15,
            color: Colors.blueAccent,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Cloud
        const Positioned(
          top: -20,
          left: 100,
          child: Icon(Icons.cloud, size: 130, color: Colors.grey),
        ),

        // Multiple rain drops
        _drop(120),
        _drop(140),
        _drop(160),
        _drop(180),
      ],
    );
  }
}
