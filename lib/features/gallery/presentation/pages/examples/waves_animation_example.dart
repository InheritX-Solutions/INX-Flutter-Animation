import 'dart:math';
import 'package:flutter/material.dart';

class WavesAnimationExample extends StatefulWidget {
  const WavesAnimationExample({super.key});

  @override
  State<WavesAnimationExample> createState() => _WavesAnimationExampleState();
}

class _WavesAnimationExampleState extends State<WavesAnimationExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Custom Painter Waves")),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: WavePainter(_controller.value),
            child: Container(),
          );
        },
      ),
    );
  }
}

class WavePainter extends CustomPainter {
  final double animationValue;
  WavePainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue.withOpacity(0.5)
      ..style = PaintingStyle.fill;

    final path = Path();
    final yOffset = size.height * 0.7;
    final amplitude = 20.0;

    path.moveTo(0, yOffset);
    for (double i = 0; i <= size.width; i++) {
      path.lineTo(
        i,
        yOffset + sin((i / size.width * 2 * pi) + (animationValue * 2 * pi)) * amplitude,
      );
    }
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);

    final path2 = Path();
    paint.color = Colors.blue.withOpacity(0.3);
    path2.moveTo(0, yOffset + 10);
    for (double i = 0; i <= size.width; i++) {
      path2.lineTo(
        i,
        yOffset + 10 + sin((i / size.width * 2 * pi) - (animationValue * 2 * pi)) * (amplitude + 5),
      );
    }
    path2.lineTo(size.width, size.height);
    path2.lineTo(0, size.height);
    path2.close();

    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
