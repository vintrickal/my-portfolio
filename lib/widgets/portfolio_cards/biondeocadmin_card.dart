import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'card_shell.dart';

/// "BiondEOC Admin" promo canvas — navy command-center backdrop matching
/// the BiondEOC mobile card so the two read as a paired suite, big brand
/// copy on the left, a landscape iPad-style tablet mock on the right
/// showing the EMERGENCY COMMAND SYSTEM dashboard.
///
/// Web-only project — `cat: {'web'}` in `portfolio_section.dart`.
class BiondeocAdminCard extends StatelessWidget {
  const BiondeocAdminCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const PortfolioCardShell(
      canvas: _BiondeocAdminCanvas(),
      mobileTitle: 'BiondEOC Admin',
      mobileTagline: 'Emergency Command System',
      mobileImageAsset: 'assets/portfolio/biondeocadmin_screen.png',
      // Landscape web dashboard — skip the mobile phone frame wrapper and
      // render with rounded corners instead so it doesn't look stranded.
      mobileImageHasFrame: true,
      mobileGradient: RadialGradient(
        center: Alignment(-0.6, -0.5),
        radius: 1.4,
        colors: [Color(0xFF1F3A6E), Color(0xFF0E1A3D), Color(0xFF06102A)],
        stops: [0.0, 0.55, 1.0],
      ),
      mobileTitleColor: Colors.white,
      mobileTaglineColor: Color(0xFFFFC94A),
      // Web admin dashboard — replaces the default dimmed Apple + Play
      // placeholders with a single clickable website globe icon.
      websiteUrl: 'https://biondsolutions.com/#/login',
    );
  }
}

class _BiondeocAdminCanvas extends StatelessWidget {
  const _BiondeocAdminCanvas();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        // Same navy radial gradient as the BiondEOC mobile card —
        // signals these are siblings in the same product suite.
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
          // Soft cyan radar-pulse rings bottom-left (lifted from BiondEOC's
          // visual language so the two cards rhyme).
          Positioned(
            left: -120,
            bottom: -120,
            child: SizedBox(
              width: 340,
              height: 340,
              child: CustomPaint(painter: _PulseRingsPainter()),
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
                    color: Color(0xFFFFC94A),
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
                    color: const Color(0xFFFFC94A),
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
                    'BiondEOC',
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
                      color: const Color(0xFFFFC94A),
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

/// Concentric soft rings — same painter shape as BiondEOC's mobile card so
/// the admin / end-user pair read as one product family.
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
    canvas.drawCircle(
      center,
      4,
      Paint()..color = const Color(0xFF6FB1FF).withValues(alpha: 0.45),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Landscape iPad-style frame — same shape as PaddleQ's tablet so the web
/// cards share a consistent mockup language.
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
              'assets/portfolio/biondeocadmin_screen.png',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              // Cubic downsampling keeps the dashboard text + chart labels
              // crisp when the 1912×911 source squeezes into the iPad.
              filterQuality: FilterQuality.high,
              errorBuilder: (_, __, ___) => Container(
                color: const Color(0xFFE8E8E8),
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Drop biondeocadmin_screen.png\nat assets/portfolio/',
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
