import 'package:flutter/cupertino.dart';
import 'dart:math';
import 'package:flutter/material.dart';

class rain_animation extends StatefulWidget {
  const rain_animation({super.key});

  @override
  State<rain_animation> createState() => _rain_animationstate();
}
class _rain_animationstate extends State<rain_animation> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<RainDrop> _drops = List.generate(50, (index) => RainDrop());

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 1)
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
      // 1. THE APP BAR
      extendBodyBehindAppBar: true, // Makes the rain go behind the AppBar
      appBar: AppBar(
        title: const Text("Weather View",style: TextStyle(
          color: Colors.white, // Sets text to white
          fontWeight: FontWeight.bold,
        ),),
        backgroundColor: Colors.transparent, // Transparent to see the storm
        elevation: 10,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          color: Colors.white,
          onPressed: () => Navigator.pop(context), // The "Back" action
        ),
      ),

      // 2. THE BACKGROUND COLOR
      backgroundColor: Colors.blueGrey[900],

      // 3. THE BODY (Rain + Clouds)
      body: Stack(
        children: [
          // The Rain Animation
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              for (var drop in _drops) {
                drop.fall(MediaQuery.of(context).size.height);
              }
              return CustomPaint(
                size: Size.infinite,
                painter: RainPainter(drops: _drops),
              );
            },
          ),

          // The Cloud Icons
          _buildClouds(0.1),

          const Center(
            child: Text(
              "Heavy Rain Expected",
              style: TextStyle(color: Colors.white70, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }

// 2. Update the method logic
  Widget _buildClouds(double animationValue) {
    // We use the animationValue (0.0 to 1.0) to calculate a horizontal offset
    // Screen width * animationValue makes them slide across the whole screen
    double screenWidth = MediaQuery.of(context).size.width;
    double offset = animationValue * screenWidth;

    return Positioned(
      top: 100,
      left: -150 + offset, // Start slightly off-screen to the left
      child: Row(
        children: [
          Icon(Icons.cloud, size: 100, color: Colors.white24),
          const SizedBox(width: 20),
          Icon(Icons.cloud, size: 150, color: Colors.white30),
          const SizedBox(width: 40),
          Icon(Icons.cloud, size: 80, color: Colors.white24),
          // Add one more cloud or duplicate the row to prevent a "gap"
          // when the first clouds move off-screen
          const SizedBox(width: 100),
          Icon(Icons.cloud, size: 120, color: Colors.white24),
        ],
      ),
    );
  }
}

class RainPainter extends CustomPainter {
  final List<RainDrop> drops;
  RainPainter({required this.drops});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.4) // Rain color
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    for (var drop in drops) {
      // Draw a line starting at (x,y) and ending slightly lower (y + 15)
      canvas.drawLine(Offset(drop.x, drop.y), Offset(drop.x, drop.y + 15), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
// 1. THE LOGIC: This class tracks where one single drop is
class RainDrop {
  double x = Random().nextDouble() * 400; // Random horizontal position
  double y = Random().nextDouble() * 800; // Random vertical position
  double speed = Random().nextDouble() * 7 + 5; // Variation in fall speed

  void fall(double height) {
    y += speed;
    if (y > 800) { // If it goes off screen, teleport it back to the top
      y = -10;
      x = Random().nextDouble() * 400;
    }
  }
}