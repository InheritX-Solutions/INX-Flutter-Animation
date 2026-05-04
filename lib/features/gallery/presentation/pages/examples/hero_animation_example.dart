import 'package:flutter/material.dart';

class HeroAnimationExample extends StatelessWidget {
  const HeroAnimationExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hero Animations")),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: 4,
        itemBuilder: (context, index) {
          final heroTag = 'hero-tag-$index';
          final color = Colors.primaries[index % Colors.primaries.length];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HeroDetailScreen(heroTag: heroTag, color: color),
                ),
              );
            },
            child: Hero(
              tag: heroTag,
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Icon(Icons.star, color: Colors.white, size: 48),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class HeroDetailScreen extends StatelessWidget {
  final String heroTag;
  final Color color;

  const HeroDetailScreen({super.key, required this.heroTag, required this.color});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hero Detail")),
      body: Column(
        children: [
          Hero(
            tag: heroTag,
            child: Container(
              height: 300,
              width: double.infinity,
              color: color,
              child: const Icon(Icons.star, color: Colors.white, size: 120),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(24.0),
            child: Text(
              "Notice how the widget smoothly transitions from the previous screen. This is the power of Hero animations in Flutter.",
              style: TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}
