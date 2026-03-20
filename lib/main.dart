import 'package:flutter/material.dart';

void main() {
  runApp(const AnimationShowcaseApp());
}

class AnimationShowcaseApp extends StatelessWidget {
  const AnimationShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Animation Showcase',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const AnimationShowcasePage(),
    );
  }
}

class AnimationShowcasePage extends StatelessWidget {
  const AnimationShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explicit & Implicit Animations'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: const SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ExplicitFadeLogoCard(),
              SizedBox(height: 16),
              ImplicitAnimatedContainerCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class ExplicitFadeLogoCard extends StatefulWidget {
  const ExplicitFadeLogoCard({super.key});

  @override
  State<ExplicitFadeLogoCard> createState() => _ExplicitFadeLogoCardState();
}

class _ExplicitFadeLogoCardState extends State<ExplicitFadeLogoCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleFade() {
    if (_controller.status == AnimationStatus.completed) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('1) Explicit Animation (AnimationController)',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Center(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: const FlutterLogo(size: 100),
              ),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(
                onPressed: _toggleFade,
                child: const Text('Toggle Fade'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ImplicitAnimatedContainerCard extends StatefulWidget {
  const ImplicitAnimatedContainerCard({super.key});

  @override
  State<ImplicitAnimatedContainerCard> createState() =>
      _ImplicitAnimatedContainerCardState();
}

class _ImplicitAnimatedContainerCardState
    extends State<ImplicitAnimatedContainerCard> {
  bool _expanded = false;

  void _toggleContainer() {
    setState(() {
      _expanded = !_expanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('2) Implicit Animation (AnimatedContainer)',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                width: _expanded ? 220 : 120,
                height: _expanded ? 120 : 120,
                decoration: BoxDecoration(
                  color: _expanded ? Colors.teal : Colors.orange,
                  borderRadius: BorderRadius.circular(_expanded ? 24 : 8),
                ),
                alignment:
                    _expanded ? Alignment.centerRight : Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: const FlutterLogo(size: 48),
              ),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(
                onPressed: _toggleContainer,
                child: const Text('Animate Container'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
