import 'package:flutter/material.dart';

class SkillSwapAnimatedLogo extends StatefulWidget {
  final double size;
  const SkillSwapAnimatedLogo({super.key, this.size = 120});

  @override
  State<SkillSwapAnimatedLogo> createState() => _SkillSwapAnimatedLogoState();
}

class _SkillSwapAnimatedLogoState extends State<SkillSwapAnimatedLogo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.9, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.deepPurple.withOpacity(0.5),
              blurRadius: 20,
              spreadRadius: 5,
            ),
          ],
          gradient: const LinearGradient(
            colors: [
              Colors.deepPurple,
              Colors.purpleAccent,
              Colors.blueAccent,
              Colors.cyanAccent,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Text(
            'S',
            style: TextStyle(
              fontSize: widget.size * 0.5,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.black45,
                  offset: Offset(2, 2),
                  blurRadius: 5,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
