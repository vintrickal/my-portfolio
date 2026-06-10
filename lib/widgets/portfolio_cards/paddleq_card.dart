import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'card_shell.dart';

/// "PaddleQ" promo canvas — pickleball-court green gradient, big brand
/// copy on the left, a landscape iPad-style tablet mock on the right
/// showing the PaddleQ web app's session-setup screen.
///
/// Web-only project — `cat: {'web'}` in `portfolio_section.dart`.
class PaddleqCard extends StatelessWidget {
  const PaddleqCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const PortfolioCardShell(
      canvas: _PaddleqCanvas(),
      mobileTitle: 'PaddleQ',
      mobileTagline: 'Pickleball Session Manager',
      mobileImageAsset: 'assets/portfolio/paddleq_screen.png',
      // Landscape web screenshot — skip the mobile phone frame wrapper and
      // render with rounded corners instead so it doesn't look stranded.
      mobileImageHasFrame: true,
      mobileGradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF0F7B3E), Color(0xFF043B1E)],
      ),
      mobileTitleColor: Colors.white,
      mobileTaglineColor: Color(0xFFFFE04A), // pickleball yellow
      // Web-only project — no App Store / Play Store. The footer renders
      // just the website globe icon, opening the deployed app.
      websiteUrl: 'https://paddleq.pages.dev/',
    );
  }
}

class _PaddleqCanvas extends StatelessWidget {
  const _PaddleqCanvas();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        // Pickleball court green — picks up the green CTAs ("Setup court",
        // "Doubles" selection chip) visible in the PaddleQ web UI.
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F7B3E), Color(0xFF043B1E)],
        ),
      ),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          // Soft yellow circle top-right — evokes a pickleball.
          Positioned(
            right: -50,
            top: -50,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: const Color(0xFFFFE04A).withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
            ),
          ),
          // Court-line dash strokes bottom-left.
          Positioned(
            left: -20,
            bottom: 80,
            child: Transform.rotate(
              angle: -0.25,
              child: Container(
                width: 220,
                height: 3,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
          Positioned(
            left: -10,
            bottom: 60,
            child: Transform.rotate(
              angle: -0.25,
              child: Container(
                width: 160,
                height: 3,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
          // "WEB APP" pip top-left, matches the live-ticker badges on the
          // EOC cards so the gallery reads consistently.
          Positioned(
            left: 42,
            top: 60,
            child: Row(
              children: [
                Container(
                  width: 9,
                  height: 9,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFE04A),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 9),
                Text(
                  'WEB APP',
                  style: AppFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2.5,
                    color: const Color(0xFFFFE04A),
                  ),
                ),
              ],
            ),
          ),
          // Title + tagline left.
          Positioned(
            left: 42,
            top: 170,
            child: SizedBox(
              width: 200,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'PaddleQ',
                    style: AppFonts.poppins(
                      fontSize: 40,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      color: Colors.white,
                      height: 1.05,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Pickleball Session Manager',
                    style: AppFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFFFFE04A),
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // iPad-style tablet mock right. Shifted + shrunk so the tablet
          // doesn't overlap the title / tagline on the left.
          const Positioned(
            right: 30,
            top: 135,
            child: _PaddleqTablet(),
          ),
        ],
      ),
    );
  }
}

/// Landscape iPad-style frame — rounded dark body, thin bezels, no notch,
/// tiny front-camera pinhole at top-center. Hosts the PaddleQ web
/// screenshot inside.
class _PaddleqTablet extends StatelessWidget {
  const _PaddleqTablet();

  @override
  Widget build(BuildContext context) {
    return Container(
      // Shrunk from 360×240 → 310×207 so the tablet doesn't overlap the
      // title / tagline block on the left. Aspect (1.50:1) preserved.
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
              'assets/portfolio/paddleq_screen.png',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              // Cubic downsampling — the 1905×910 source gets squeezed
              // ~5× to fit inside the iPad mockup; default bilinear was
              // producing visible blockiness on the text.
              filterQuality: FilterQuality.high,
              errorBuilder: (_, __, ___) => Container(
                color: const Color(0xFFE8E8E8),
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Drop paddleq_screen.png\nat assets/portfolio/',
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
          // Front-camera pinhole.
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
