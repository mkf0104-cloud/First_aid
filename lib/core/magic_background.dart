import 'dart:math';

import 'package:material_ui/material_ui.dart';

/// Night-sky gradient with slowly drifting, twinkling dots and stars.
class MagicBackground extends StatefulWidget {
  const MagicBackground({super.key, required this.child});

  final Widget child;

  @override
  State<MagicBackground> createState() => _MagicBackgroundState();
}

class _Star {
  _Star(Random r)
      : x = r.nextDouble(),
        y = r.nextDouble(),
        size = 0.8 + r.nextDouble() * 1.8,
        twinkles = 8 + r.nextInt(12),
        drift = r.nextBool() ? 1 : 2,
        phase = r.nextDouble(),
        sparkle = r.nextInt(7) == 0;

  final double x, y, size, phase;
  final int twinkles, drift;
  final bool sparkle;
}

class _MagicBackgroundState extends State<MagicBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 40),
  )..repeat();

  late final List<_Star> stars = () {
    final r = Random(7);
    return List.generate(70, (_) => _Star(r));
  }();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF0A0E2A), Color(0xFF1E1650), Color(0xFF3B1D5E)],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          RepaintBoundary(
            child: CustomPaint(
              painter: _StarPainter(stars, _controller),
            ),
          ),
          widget.child,
        ],
      ),
    );
  }
}

class _StarPainter extends CustomPainter {
  _StarPainter(this.stars, this.animation) : super(repaint: animation);

  final List<_Star> stars;
  final Animation<double> animation;

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    for (final s in stars) {
      // Drift upward; whole numbers of cycles keep the loop seamless.
      final y = (((s.y - t * s.drift) % 1) + 1) % 1;
      final glow = (sin(2 * pi * (t * s.twinkles + s.phase)) + 1) / 2;
      final paint = Paint()
        ..color = const Color(0xFFFFF3D0).withValues(alpha: 0.25 + 0.65 * glow);
      final cx = s.x * size.width;
      final cy = y * size.height;

      if (s.sparkle) {
        final r = s.size * 3.2;
        final path = Path()
          ..moveTo(cx, cy - r)
          ..quadraticBezierTo(cx, cy, cx + r, cy)
          ..quadraticBezierTo(cx, cy, cx, cy + r)
          ..quadraticBezierTo(cx, cy, cx - r, cy)
          ..quadraticBezierTo(cx, cy, cx, cy - r)
          ..close();
        canvas.drawPath(path, paint);
      } else {
        canvas.drawCircle(Offset(cx, cy), s.size, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _StarPainter oldDelegate) => false;
}
