import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:inheritx_animations_showcase/features/gallery/presentation/pages/examples/animated_list_example.dart';
import 'package:inheritx_animations_showcase/features/gallery/presentation/pages/examples/curved_animations_example.dart';
import 'package:inheritx_animations_showcase/features/gallery/presentation/pages/examples/explicit_animations_example.dart';
import 'package:inheritx_animations_showcase/features/gallery/presentation/pages/examples/hero_animation_example.dart';
import 'package:inheritx_animations_showcase/features/gallery/presentation/pages/examples/implicit_animations_example.dart';
import 'package:inheritx_animations_showcase/features/gallery/presentation/pages/examples/lottie_example.dart';
import 'package:inheritx_animations_showcase/features/gallery/presentation/pages/examples/physics_animation_example.dart';
import 'package:inheritx_animations_showcase/features/gallery/presentation/pages/examples/staggered_list_example.dart';
import 'package:inheritx_animations_showcase/features/gallery/presentation/pages/examples/tween_animation_builder_example.dart';
import 'package:inheritx_animations_showcase/features/gallery/presentation/pages/examples/waves_animation_example.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<AnimationExample> examples = [
      AnimationExample(
        title: "Staggered List",
        subtitle: "Items appearing one by one with delay",
        icon: Icons.list,
        page: const StaggeredListExample(),
      ),
      AnimationExample(
        title: "Implicit Animations",
        subtitle: "AnimatedContainer, Opacity, and more",
        icon: Icons.auto_awesome,
        page: const ImplicitAnimationsExample(),
      ),
      AnimationExample(
        title: "Explicit Animations",
        subtitle: "Controller-based Rotation and Scale",
        icon: Icons.refresh,
        page: const ExplicitAnimationsExample(),
      ),
      AnimationExample(
        title: "Custom Painter Waves",
        subtitle: "Math-driven wave animations",
        icon: Icons.waves,
        page: const WavesAnimationExample(),
      ),
      AnimationExample(
        title: "Hero Transitions",
        subtitle: "Seamless screen-to-screen elements",
        icon: Icons.bolt,
        page: const HeroAnimationExample(),
      ),
      AnimationExample(
        title: "Physics Based",
        subtitle: "Spring and friction simulations",
        icon: Icons.fitness_center,
        page: const PhysicsAnimationExample(),
      ),
      AnimationExample(
        title: "Lottie Animations",
        subtitle: "Complex vector-based JSON animations",
        icon: Icons.play_circle_outline,
        page: const LottieExample(),
      ),
      AnimationExample(
        title: "Animated List",
        subtitle: "Insert and remove items with style",
        icon: Icons.format_list_bulleted,
        page: const AnimatedListExample(),
      ),
      AnimationExample(
        title: "Curves Comparison",
        subtitle: "Visualizing different easing curves",
        icon: Icons.timeline,
        page: const CurvedAnimationsExample(),
      ),
      AnimationExample(
        title: "Tween Animation Builder",
        subtitle: "Custom value interpolation",
        icon: Icons.transform,
        page: const TweenAnimationBuilderExample(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Animations Gallery"),
        centerTitle: true,
      ),
      body: AnimationLimiter(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: examples.length,
          itemBuilder: (context, index) {
            return AnimationConfiguration.staggeredList(
              position: index,
              duration: const Duration(milliseconds: 500),
              child: SlideAnimation(
                horizontalOffset: 50.0,
                child: FadeInAnimation(
                  child: _buildExampleCard(context, examples[index]),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildExampleCard(BuildContext context, AnimationExample example) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Icon(example.icon, color: Theme.of(context).primaryColor, size: 32),
        title: Text(
          example.title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Text(example.subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => example.page),
          );
        },
      ),
    );
  }
}

class AnimationExample {
  final String title;
  final String subtitle;
  final IconData icon;
  final Widget page;

  AnimationExample({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.page,
  });
}
