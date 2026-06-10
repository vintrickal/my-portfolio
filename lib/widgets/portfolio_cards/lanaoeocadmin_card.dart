import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'card_shell.dart';

/// "LanaoEOC Admin" promo canvas — deep teal command-center backdrop
/// matching the LanaoEOC mobile card so the two read as a paired suite,
/// big brand copy on the left, a landscape iPad-style tablet mock on the
/// right showing the Lanao del Sur admin dashboard.
///
/// Web-only project — `cat: {'web'}` in `portfolio_section.dart`.
class LanaoeocAdminCard extends StatelessWidget {
  const LanaoeocAdminCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const PortfolioCardShell(
      canvas: _LanaoeocAdminCanvas(),
      mobileTitle: 'LanaoEOC Admin',
      mobileTagline: 'Emergency Command System',
      mobileImageAsset: 'assets/portfolio/lanaoeocadmin_screen.png',
      // Landscape web dashboard — skip the mobile phone frame wrapper and
      // render with rounded corners instead so it doesn't look stranded.
      mobileImageHasFrame: true,
      mobileGradient: RadialGradient(
        center: Alignment(-0.55, -0.4),
        radius: 1.4,
        colors: [Color(0xFF0F5A52), Color(0xFF073A36), Color(0xFF021B19)],
        stops: [0.0, 0.55, 1.0],
      ),
      mobileTitleColor: Colors.white,
      mobileTaglineColor: Color(0xFFB6E36C),
      // Web admin dashboard — replaces the default dimmed Apple + Play
      // placeholders with a single clickable website globe icon.
      websiteUrl: 'https://lanao.biondsolutions.com/#/dashboard',
    );
  }
}

class _LanaoeocAdminCanvas extends StatelessWidget {
  const _LanaoeocAdminCanvas();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        // Same deep teal radial gradient as the LanaoEOC mobile card —
        // signals these are siblings in the same product suite.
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
          // Diagonal weather-scan hatching bottom-left — same decorative
          // beat as LanaoEOC's mobile card so the two cards rhyme.
          Positioned(
            left: -40,
            bottom: -40,
            child: SizedBox(
              width: 320,
              height: 240,
              child: CustomPaint(painter: _ScanLinesPainter()),
            ),
          ),
          // "COMMAND CENTER" pip top-left.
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
                  'COMMAND CENTER',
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
            top: 165,
            child: SizedBox(
              width: 210,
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
                      height: 1.0,
                    ),
                  ),
                  Text(
                    'Admin',
                    style: AppFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.5,
                      color: Colors.white.withValues(alpha: 0.6),
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Emergency Command System',
                    style: AppFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFFB6E36C),
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // iPad-style tablet mock right. Shifted to right:30 to give the
          // title slot (x=42–252) clear horizontal space — the previous
          // right:24 + 360-wide tablet was overlapping the title text.
          const Positioned(
            right: 30,
            top: 135,
            child: _AdminTablet(),
          ),
        ],
      ),
    );
  }
}

/// Diagonal scan lines — same painter shape as LanaoEOC's mobile card so
/// the admin / end-user pair read as one product family.
class _ScanLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF7AD9CC).withValues(alpha: 0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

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

/// Landscape iPad-style frame — same shape as PaddleQ / BiondEOC Admin so
/// the web cards share a consistent mockup language.
class _AdminTablet extends StatelessWidget {
  const _AdminTablet();

  @override
  Widget build(BuildContext context) {
    return Container(
      // Shrunk from 360×240 → 310×207 so the tablet doesn't overlap the
      // title block on the left. Aspect (1.50:1) preserved.
      width: 310,
      height: 207,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            offset: Offset(0, 22),
            blurRadius: 44,
            color: Color.fromRGBO(0, 0, 0, 0.45),
          ),
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              'assets/portfolio/lanaoeocadmin_screen.png',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              // Cubic downsampling keeps the dashboard text + chart labels
              // crisp when the 1907×910 source squeezes into the iPad.
              filterQuality: FilterQuality.high,
              errorBuilder: (_, __, ___) => Container(
                color: const Color(0xFFE8E8E8),
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Drop lanaoeocadmin_screen.png\nat assets/portfolio/',
                    textAlign: TextAlign.center,
                    style: AppFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF6F6F6F),
                      height: 1.5,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 2,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  color: Color(0xFF050505),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
