import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'card_shell.dart';

/// "LanaoEOC" promo canvas — deep teal backdrop with diagonal weather-scan
/// lines, brand copy on the left, scaled phone mock with a real screenshot
/// of the Lanao del Sur emergency response feed on the right.
class LanaoeocCard extends StatelessWidget {
  const LanaoeocCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const PortfolioCardShell(
      canvas: _LanaoeocCanvas(),
      mobileTitle: 'LanaoEOC',
      mobileTagline: 'Lanao del Sur Emergency Response',
      mobileImageAsset: 'assets/portfolio/lanaoeoc_screen.png',
      mobileGradient: RadialGradient(
        center: Alignment(-0.55, -0.4),
        radius: 1.4,
        colors: [Color(0xFF0F5A52), Color(0xFF073A36), Color(0xFF021B19)],
        stops: [0.0, 0.55, 1.0],
      ),
      mobileTitleColor: Colors.white,
      mobileTaglineColor: Color(0xFFB6E36C),
      appStoreUrl: 'https://apps.apple.com/ph/app/lanaoeoc/id6744570282',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=com.biond.lanaoeoc&pcampaignid=web_share',
    );
  }
}

class _LanaoeocCanvas extends StatelessWidget {
  const _LanaoeocCanvas();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        // Deep teal — picks up the Lanao del Sur logo greens and reads
        // distinct from BiondEOC's navy on the same row.
        gradient: RadialGradient(
          center: Alignment(-0.55, -0.4),
          radius: 1.4,
          colors: [Color(0xFF0F5A52), Color(0xFF073A36), Color(0xFF021B19)],
          stops: [0.0, 0.55, 1.0],
        ),
      ),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          // Diagonal weather-scan hatching in the bottom-left quadrant —
          // a different decorative beat than BiondEOC's pulse rings.
          Positioned(
            left: -40,
            bottom: -40,
            child: SizedBox(
              width: 320,
              height: 240,
              child: CustomPaint(painter: _ScanLinesPainter()),
            ),
          ),
          // "ADVISORY • LIVE" pip top-left, echoes the rainfall-advisory
          // ticker chrome visible in the screenshot.
          Positioned(
            left: 42,
            top: 60,
            child: Row(
              children: [
                Container(
                  width: 9,
                  height: 9,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFB347),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 9),
                Text(
                  'ADVISORY • LIVE',
                  style: AppFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2.5,
                    color: const Color(0xFFFFB347),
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
                    'LanaoEOC',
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
                    'Lanao del Sur Emergency Response',
                    style: AppFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      // Soft lime — matches the green in the LDS logo.
                      color: const Color(0xFFB6E36C),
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
              child: const _LanaoeocPhone(),
            ),
          ),
        ],
      ),
    );
  }
}

/// Soft diagonal scan lines, evokes a weather-radar sweep without
/// reusing BiondEOC's concentric-ring motif.
class _ScanLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF7AD9CC).withValues(alpha: 0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    // 7 evenly spaced diagonal lines.
    const lineCount = 7;
    final step = size.width / (lineCount + 1);
    for (var i = 1; i <= lineCount; i++) {
      final x = step * i;
      canvas.drawLine(
        Offset(x, size.height),
        Offset(x + size.height * 0.6, 0),
        paint,
      );
    }
    // Single brighter sweep line.
    canvas.drawLine(
      Offset(size.width * 0.35, size.height),
      Offset(size.width * 0.55 + size.height * 0.6, 0),
      Paint()
        ..color = const Color(0xFF7AD9CC).withValues(alpha: 0.28)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _LanaoeocPhone extends StatelessWidget {
  const _LanaoeocPhone();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 274,
      height: 566,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: const Color(0xFF071513),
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
              'assets/portfolio/lanaoeoc_screen.png',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              errorBuilder: (_, __, ___) => Container(
                color: const Color(0xFF111111),
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    'Drop lanaoeoc_screen.png\nat assets/portfolio/',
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
                  color: const Color(0xFF03100E),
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
