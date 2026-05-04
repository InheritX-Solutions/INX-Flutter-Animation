import 'package:flutter/material.dart';

class ExplicitAnimationsExample extends StatefulWidget {
  const ExplicitAnimationsExample({super.key});

  @override
  State<ExplicitAnimationsExample> createState() => _ExplicitAnimationsExampleState();
}

class _ExplicitAnimationsExampleState extends State<ExplicitAnimationsExample>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotation;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _rotation = Tween<double>(begin: 0, end: 2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    
    _scale = Tween<double>(begin: 0.5, end: 1.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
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
      appBar: AppBar(title: const Text("Explicit Animations")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RotationTransition(
              turns: _rotation,
              child: ScaleTransition(
                scale: _scale,
                child: const FlutterLogo(size: 150),
              ),
            ),
            const SizedBox(height: 60),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _controller.stop(),
                  child: const Text("Stop"),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () => _controller.repeat(reverse: true),
                  child: const Text("Start"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
