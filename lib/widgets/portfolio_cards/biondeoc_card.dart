import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'card_shell.dart';

/// "BiondEOC" promo canvas — navy radial backdrop with radar-pulse rings,
/// brand copy on the left, scaled phone mock with a real screenshot of the
/// Davao City Emergency Response feed on the right.
class BiondeocCard extends StatelessWidget {
  const BiondeocCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const PortfolioCardShell(
      canvas: _BiondeocCanvas(),
      mobileTitle: 'BiondEOC',
      mobileTagline: 'Davao City Emergency Response',
      mobileImageAsset: 'assets/portfolio/biondeoc_screen.png',
      mobileGradient: RadialGradient(
        center: Alignment(-0.6, -0.5),
        radius: 1.4,
        colors: [Color(0xFF1F3A6E), Color(0xFF0E1A3D), Color(0xFF06102A)],
        stops: [0.0, 0.55, 1.0],
      ),
      mobileTitleColor: Colors.white,
      mobileTaglineColor: Color(0xFFFFC94A),
      appStoreUrl: 'https://apps.apple.com/ph/app/biondeoc/id6737169600',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.biond.biondEoc&pcampaignid=web_share',
    );
  }
}

class _BiondeocCanvas extends StatelessWidget {
  const _BiondeocCanvas();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(-0.6, -0.5),
          radius: 1.4,
          colors: [Color(0xFF1F3A6E), Color(0xFF0E1A3D), Color(0xFF06102A)],
          stops: [0.0, 0.55, 1.0],
        ),
      ),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          // Radar pulse rings — bottom-left, soft cyan.
          Positioned(
            left: -120,
            bottom: -120,
            child: SizedBox(
              width: 340,
              height: 340,
              child: CustomPaint(painter: _PulseRingsPainter()),
            ),
          ),
          // Tiny "ALERT" pip top-left, mirrors the live ticker chrome
          // visible in the screenshot.
          Positioned(
            left: 42,
            top: 60,
            child: Row(
              children: [
                Container(
                  width: 9,
                  height: 9,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE63946),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 9),
                Text(
                  'PDRRMO • LIVE',
                  style: AppFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2.5,
                    color: const Color(0xFFE63946),
                  ),
                ),
              ],
            ),
          ),
          // Title + tagline left.
          Positioned(
            left: 42,
            top: 160,
            child: SizedBox(
              width: 260,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'BiondEOC',
                    style: AppFonts.poppins(
                      fontSize: 38,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      color: Colors.white,
                      height: 1.05,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Davao City Emergency Response',
                    style: AppFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFFFFC94A),
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Phone mockup — coded device frame + notch, screenshot inside.
          // Scale 0.80 + top:-55 leaves ~16 px bottom padding inside the
          // 470-tall canvas while keeping the notch visible.
          Positioned(
            right: 34,
            top: -55,
            child: Transform.scale(
              alignment: Alignment.center,
              scale: 0.80,
              child: const _BiondeocPhone(),
            ),
          ),
        ],
      ),
    );
  }
}

/// Concentric soft rings to suggest a radar/alert pulse. Drawn once and
/// scaled by the parent SizedBox — no animation by design (matches the
/// other cards' static decorative chrome).
class _PulseRingsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radii = [size.width * 0.20, size.width * 0.32, size.width * 0.44];
    for (var i = 0; i < radii.length; i++) {
      final paint = Paint()
        ..color = const Color(0xFF6FB1FF).withValues(alpha: 0.15 - i * 0.04)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4;
      canvas.drawCircle(center, radii[i], paint);
    }
    // Central dot.
    canvas.drawCircle(
      center,
      4,
      Paint()..color = const Color(0xFF6FB1FF).withValues(alpha: 0.45),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _BiondeocPhone extends StatelessWidget {
  const _BiondeocPhone();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 274,
      height: 566,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0F1E),
        borderRadius: BorderRadius.circular(44),
        boxShadow: const [
          BoxShadow(
            offset: Offset(0, 30),
            blurRadius: 60,
            color: Color.fromRGBO(0, 0, 0, 0.5),
          ),
        ],
      ),
      // Option A: real screenshot inside the coded device frame + notch.
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(33),
            child: Image.asset(
              'assets/portfolio/biondeoc_screen.png',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              errorBuilder: (_, __, ___) => Container(
                color: const Color(0xFF111111),
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    'Drop biondeoc_screen.png\nat assets/portfolio/',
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
                  color: const Color(0xFF050813),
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
