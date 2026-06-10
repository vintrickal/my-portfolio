import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'card_shell.dart';

/// "PlateitUp!" promo canvas — purple gradient with decorative circles + dots
/// + waves, big white title left, full-frame phone screenshot right.
class FeastCard extends StatelessWidget {
  const FeastCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const PortfolioCardShell(
      canvas: _FeastCanvas(),
      mobileTitle: 'PlateitUp!',
      mobileTagline: 'Recipe Sharing Community',
      mobileImageAsset: 'assets/portfolio/plateitup_phone.png',
      mobileImageHasFrame: true, // asset already includes the device frame
      mobileGradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF12B073), Color(0xFF0A6F47)],
      ),
      mobileTitleColor: Colors.white,
      mobileTaglineColor: Color(0xFFE3FBE9),
      // No App Store / Play Store listing — releases live on GitHub instead,
      // so the "Download links" footer renders just the GitHub glyph.
      githubUrl: 'https://github.com/vintrickal/plateitup/releases',
    );
  }
}

class _FeastCanvas extends StatelessWidget {
  const _FeastCanvas();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        // Emerald gradient — picks up the green CTAs / category chips /
        // "Add Recipe" button used throughout the PlateitUp! UI.
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF12B073), Color(0xFF0A6F47)],
        ),
      ),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          // Striped emerald circle bottom-left.
          Positioned(
            left: 18,
            bottom: -70,
            child: _StripedCircle(
              size: 260,
              opacity: 0.55,
              colorA: const Color(0xFF1ECB87),
              colorB: const Color(0xFF0A6F47),
            ),
          ),
          // Striped yellow circle.
          const Positioned(
            left: 120,
            bottom: 30,
            child: _StripedCircle(
              size: 150,
              opacity: 1,
              colorA: Color(0xFFF6B81F),
              colorB: Color(0xFFE0A30B),
            ),
          ),
          // Dotted square top-right.
          Positioned(
            top: 30,
            right: 34,
            child: SizedBox(
              width: 74,
              height: 54,
              child: CustomPaint(painter: _DotsPainter()),
            ),
          ),
          // Wave lines top-left.
          Positioned(
            top: 40,
            left: 36,
            child: SizedBox(
              width: 96,
              height: 50,
              child: Opacity(
                opacity: 0.5,
                child: CustomPaint(painter: _WavesPainter()),
              ),
            ),
          ),
          // Title.
          Positioned(
            left: 42,
            top: 160,
            child: SizedBox(
              width: 260,
              child: Text(
                'PlateitUp!',
                style: AppFonts.poppins(
                  fontSize: 40,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  height: 1.05,
                  letterSpacing: -0.5,
                ),
              ),
            ),
          ),
          // Phone mockup — full device-frame screenshot (Option B).
          // Layout box stays 274×566; scale 0.80 + top:-55 keeps the phone
          // larger than the original 0.72 while leaving ~16 px of bottom
          // padding inside the 470-tall canvas (notch still visible up top).
          Positioned(
            right: 34,
            top: -55,
            child: Transform.scale(
              alignment: Alignment.center,
              scale: 0.80,
              child: SizedBox(
                width: 274,
                height: 566,
                child: Image.asset(
                  'assets/portfolio/plateitup_phone.png',
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StripedCircle extends StatelessWidget {
  const _StripedCircle({
    required this.size,
    required this.colorA,
    required this.colorB,
    required this.opacity,
  });
  final double size;
  final Color colorA;
  final Color colorB;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      child: ClipOval(
        child: CustomPaint(
          size: Size(size, size),
          painter: _StripesPainter(a: colorA, b: colorB),
        ),
      ),
    );
  }
}

class _StripesPainter extends CustomPainter {
  _StripesPainter({required this.a, required this.b});
  final Color a;
  final Color b;

  @override
  void paint(Canvas canvas, Size size) {
    // Background.
    canvas.drawRect(Offset.zero & size, Paint()..color = b);
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(125 * 3.14159 / 180);
    canvas.translate(-size.width, -size.height);
    final stripe = Paint()..color = a;
    const cycle = 13.0;
    const lit = 6.0;
    for (double y = 0; y < size.width * 2; y += cycle) {
      canvas.drawRect(Rect.fromLTWH(0, y, size.width * 2, lit), stripe);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _StripesPainter old) => old.a != a || old.b != b;
}

class _DotsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.3);
    const step = 8.0;
    for (double y = 0; y < size.height; y += step) {
      for (double x = 0; x < size.width; x += step) {
        canvas.drawCircle(Offset(x + 2, y + 2), 1.1, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _WavesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB8F0D2) // soft mint, reads on emerald
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    for (int row = 0; row < 4; row++) {
      final y = 7.0 + row * 12;
      final path = Path()..moveTo(2, y);
      for (double x = 2; x < 96; x += 12) {
        path.quadraticBezierTo(x + 6, y - 6, x + 12, y);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
