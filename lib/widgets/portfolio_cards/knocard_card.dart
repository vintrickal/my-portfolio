import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'card_shell.dart';

/// "The Feast" promo canvas — pastel teal background with brush strokes and
/// a curved arrow, brand copy on the left, scaled phone with a real
/// screenshot of the app on the right.
class KnoCard extends StatelessWidget {
  const KnoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const PortfolioCardShell(
      canvas: _KnoCanvas(),
      mobileTitle: 'The Feast',
      mobileTagline: 'Official App',
      mobileImageAsset: 'assets/portfolio/feast_screen.png',
      mobileGradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF4A171E), Color(0xFF1E070A)],
      ),
      mobileTitleColor: Color(0xFFF4E4C1),
      mobileTaglineColor: Color(0xFFE8A547),
      appStoreUrl:
          'https://apps.apple.com/ph/app/the-feast-official-app/id6444299441',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.thefeast.app',
    );
  }
}

class _KnoCanvas extends StatelessWidget {
  const _KnoCanvas();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        // Deep burgundy gradient — mirrors The Feast's warm dark hero with
        // red/amber neon accents.
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF4A171E), Color(0xFF1E070A)],
        ),
      ),
      child: Stack(
        children: [
          // Brush strokes — warm amber/cream over wine.
          Positioned(
            top: 40,
            left: 34,
            child: Transform.rotate(
              angle: -0.33,
              child: _Brush(
                width: 180,
                height: 30,
                color: const Color(0xFFE8A547).withValues(alpha: 0.35),
              ),
            ),
          ),
          Positioned(
            top: 62,
            left: 60,
            child: Transform.rotate(
              angle: -0.33,
              child: _Brush(
                width: 150,
                height: 22,
                color: const Color(0xFFFFD7A5).withValues(alpha: 0.22),
              ),
            ),
          ),
          Positioned(
            bottom: 46,
            right: -40,
            child: Transform.rotate(
              angle: -0.26,
              child: _Brush(
                width: 230,
                height: 34,
                color: const Color(0xFFE8A547).withValues(alpha: 0.28),
              ),
            ),
          ),
          // Arrow.
          Positioned(
            left: 30,
            bottom: 36,
            child: SizedBox(
              width: 130,
              height: 96,
              child: CustomPaint(painter: _KnoArrowPainter()),
            ),
          ),
          // Copy.
          Positioned(
            left: 44,
            top: 150,
            child: SizedBox(
              width: 220,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'The Feast',
                    style: AppFonts.poppins(
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                      color: const Color(0xFFF4E4C1), // warm cream
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Official App',
                    style: AppFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFFE8A547), // amber
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Phone — scale 0.80 + top:-55 leaves ~16 px bottom padding
          // inside the 470-tall canvas while keeping the notch visible.
          Positioned(
            right: 36,
            top: -55,
            child: Transform.scale(
              alignment: Alignment.center,
              scale: 0.80,
              child: const _KnoPhone(),
            ),
          ),
        ],
      ),
    );
  }
}

class _Brush extends StatelessWidget {
  const _Brush({
    required this.width,
    required this.height,
    required this.color,
  });
  final double width;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(40),
      ),
    );
  }
}

class _KnoArrowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE8A547) // amber, matches tagline
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final path = Path()
      ..moveTo(12, 84)
      ..cubicTo(30, 44, 64, 30, 104, 50);
    canvas.drawPath(path, paint);
    final head = Path()
      ..moveTo(90, 40)
      ..lineTo(106, 50)
      ..lineTo(91, 59);
    canvas.drawPath(head, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _KnoPhone extends StatelessWidget {
  const _KnoPhone();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 274,
      height: 566,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: const Color(0xFF140A2E),
        borderRadius: BorderRadius.circular(44),
        boxShadow: const [
          BoxShadow(
            offset: Offset(0, 30),
            blurRadius: 60,
            color: Color.fromRGBO(0, 0, 0, 0.5),
          ),
        ],
      ),
      // Option A: keep the coded device frame + notch, but use a real
      // screenshot as the screen content instead of the hand-coded UI.
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(33),
            child: Image.asset(
              'assets/portfolio/feast_screen.png',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              errorBuilder: (_, __, ___) => Container(
                color: const Color(0xFF111111),
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    'Drop feast_screen.png\nat assets/portfolio/',
                    textAlign: TextAlign.center,
                    style: AppFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFFCFCFCF),
                      height: 1.5,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 10,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 90,
                height: 22,
                decoration: BoxDecoration(
                  color: const Color(0xFF0A0518),
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
