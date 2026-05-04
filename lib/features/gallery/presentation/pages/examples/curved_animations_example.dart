import 'package:flutter/material.dart';

class CurvedAnimationsExample extends StatefulWidget {
  const CurvedAnimationsExample({super.key});

  @override
  State<CurvedAnimationsExample> createState() => _CurvedAnimationsExampleState();
}

class _CurvedAnimationsExampleState extends State<CurvedAnimationsExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final Map<String, Curve> _curves = {
    'Linear': Curves.linear,
    'Bounce Out': Curves.bounceOut,
    'Elastic Out': Curves.elasticOut,
    'Slow Middle': Curves.slowMiddle,
    'Decelerate': Curves.decelerate,
    'Ease In Quad': Curves.easeInQuad,
  };

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Curves Comparison")),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          ..._curves.entries.map((entry) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.key, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                _AnimatedBall(controller: _controller, curve: entry.value),
                const SizedBox(height: 24),
              ],
            );
          }),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: () {
              if (_controller.status == AnimationStatus.completed) {
                _controller.reverse();
              } else {
                _controller.forward();
              }
            },
            child: const Text("Run Comparison"),
          ),
        ],
      ),
    );
  }
}

class _AnimatedBall extends StatelessWidget {
  final AnimationController controller;
  final Curve curve;

  const _AnimatedBall({required this.controller, required this.curve});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          final animation = CurvedAnimation(parent: controller, curve: curve);
          return Align(
            alignment: Alignment(lerpDouble(-1, 1, animation.value)!, 0),
            child: Container(
              width: 30,
              height: 30,
              decoration: const BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
            ),
          );
        },
      ),
    );
  }

  double? lerpDouble(num a, num b, double t) => a + (b - a) * t;
}
