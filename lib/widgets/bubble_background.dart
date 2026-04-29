import 'dart:math';
import 'package:flutter/material.dart';

// ── Model ────────────────────────────────────────────────────
class Bubble {
  double x;
  double y;
  final double radius;
  final double speed;
  final double opacity;

  Bubble({
    required this.x,
    required this.y,
    required this.radius,
    required this.speed,
    required this.opacity,
  });
}

// ── Grid Painter ─────────────────────────────────────────────
class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF3D5AF1).withOpacity(0.05)
      ..strokeWidth = 1;

    const spacing = 30.0;
    for (double x = 0; x <= size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y <= size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(GridPainter _) => false;
}

// ── Bubble Background Widget ──────────────────────────────────
class BubbleBackground extends StatefulWidget {
  final Widget child;
  const BubbleBackground({super.key, required this.child});

  @override
  State<BubbleBackground> createState() => _BubbleBackgroundState();
}

class _BubbleBackgroundState extends State<BubbleBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Bubble> _bubbles;
  final Random _random = Random();
  Size _screenSize = Size.zero;

  @override
  void initState() {
    super.initState();
    _bubbles = [];
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..addListener(_updateBubbles);
    _controller.repeat();
  }

  void _initBubbles(Size size) {
    _screenSize = size;
    _bubbles = List.generate(18, (i) {
      return Bubble(
        x: _random.nextDouble() * size.width,
        y: _random.nextDouble() * size.height,
        radius: 8 + _random.nextDouble() * 28,
        speed: 0.3 + _random.nextDouble() * 0.7,
        opacity: 0.08 + _random.nextDouble() * 0.15,
      );
    });
  }

  void _updateBubbles() {
    if (_screenSize == Size.zero) return;
    setState(() {
      for (final b in _bubbles) {
        b.y -= b.speed;
        if (b.y + b.radius < 0) {
          b.y = _screenSize.height + b.radius;
          b.x = _random.nextDouble() * _screenSize.width;
        }
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);
        if (_bubbles.isEmpty) _initBubbles(size);

        return Stack(
          children: [
            // Gradient background
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFE8ECFF),
                    Color(0xFFD6DCFF),
                    Color(0xFFEBF0FF),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            // Grid dots pattern
            CustomPaint(size: size, painter: GridPainter()),
            // Floating bubbles
            ..._bubbles.map(
              (b) => Positioned(
                left: b.x - b.radius,
                top: b.y - b.radius,
                child: Container(
                  width: b.radius * 2,
                  height: b.radius * 2,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(
                        0xFF3D5AF1,
                      ).withOpacity(b.opacity * 1.5),
                      width: 1.5,
                    ),
                    color: const Color(0xFF3D5AF1).withOpacity(b.opacity * 0.3),
                  ),
                ),
              ),
            ),
            // Page content
            widget.child,
          ],
        );
      },
    );
  }
}
