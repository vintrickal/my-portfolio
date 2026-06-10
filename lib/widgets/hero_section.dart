import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';

/// Hero: gray bg with a diagonal black panel clipped on the right.
/// Left column has the TG logo, "Hi, I am", name, role, social icons.
/// The black panel hosts a portrait image and a small italic caption.
class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final pad = pagePadding(width);
    final isMobile = width < kMobileBreak;

    if (isMobile) return _MobileHero(pad: pad, width: width);

    return SizedBox(
      height: 660,
      child: Stack(
        children: [
          // Background gray fills naturally via parent scaffold.
          // Diagonal black panel — clip-path:polygon(50% 0, 100% 0, 100% 100%, 38% 100%).
          Positioned.fill(
            child: ClipPath(
              clipper: _DiagonalPanelClipper(),
              child: Container(color: AppColors.panelBlack),
            ),
          ),
          // Hero portrait inside the black panel — renders at its natural
          // aspect ratio by binding only the width (no height/top, no
          // clamp), so the photo scales proportionally with the viewport.
          Positioned(
            right: 0,
            bottom: -25,
            width: width * 0.42,
            child: const _PortraitSlot(),
          ),
          // Left content column — explicitly bounded vertically so the
          // inner Column's Spacer() has room to push content apart.
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: width * 0.46,
            child: Padding(
              padding: EdgeInsets.fromLTRB(pad, 64, pad, 64),
              child: const _HeroLeftColumn(),
            ),
          ),
        ],
      ),
    );
  }
}

class _DiagonalPanelClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    // polygon(50% 0, 100% 0, 100% 100%, 38% 100%)
    final w = size.width;
    final h = size.height;
    return Path()
      ..moveTo(w * 0.50, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h)
      ..lineTo(w * 0.38, h)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _HeroLeftColumn extends StatelessWidget {
  const _HeroLeftColumn();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // TG logo (skew approximation).
        Transform(
          alignment: Alignment.center,
          transform: Matrix4.skewX(-0.14),
          child: Text(
            'VPA',
            style: AppFonts.poppins(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              letterSpacing: -2,
              color: const Color(0xFF111111),
              height: 1,
            ),
          ),
        ),
        const Spacer(),
        Text(
          'Hi, I am',
          style: AppFonts.poppins(
            fontSize: clampVw(width, 16, 0.014, 20),
            fontWeight: FontWeight.w500,
            color: const Color(0xFF1F1F1F),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Vince Patrick Alferez',
          style: AppFonts.poppins(
            fontSize: clampVw(width, 38, 0.05, 58),
            fontWeight: FontWeight.w700,
            color: const Color(0xFF111111),
            height: 1.04,
            letterSpacing: -1,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Flutter Developer',
          style: AppFonts.poppins(
            fontSize: clampVw(width, 13, 0.011, 16),
            fontWeight: FontWeight.w600,
            color: AppColors.muted,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 60),
        const _SocialRow(),
        const Spacer(),
      ],
    );
  }
}

class _SocialRow extends StatelessWidget {
  const _SocialRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: const [
        _SocialIcon(
          icon: Icons.alternate_email,
          tooltip: 'Email — vincepatrickalferez@gmail.com',
          url: 'mailto:vincepatrickalferez@gmail.com',
        ),
        SizedBox(width: 12),
        _SocialIcon(
          icon: Icons.code,
          tooltip: 'GitHub — vintrickal',
          url: 'https://github.com/vintrickal',
        ),
        SizedBox(width: 12),
        _SocialIcon(
          icon: Icons.business_center,
          tooltip: 'LinkedIn — Vince Patrick Alferez',
          url:
              'https://www.linkedin.com/in/vince-patrick-alferez-80095b167/',
        ),
      ],
    );
  }
}

class _SocialIcon extends StatefulWidget {
  const _SocialIcon({
    required this.icon,
    required this.tooltip,
    required this.url,
  });
  final IconData icon;
  final String tooltip;
  final String url;

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool _hover = false;

  Future<void> _open() async {
    final uri = Uri.parse(widget.url);
    try {
      // externalApplication on web → opens in a new tab (preserves the
      // portfolio); on desktop/mobile → hands off to the OS default
      // browser / mail client.
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      // Silent — keeping the icon row visually unchanged on failure.
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Tooltip(
        message: widget.tooltip,
        child: GestureDetector(
          onTap: _open,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            transform: Matrix4.translationValues(0, _hover ? -2 : 0, 0),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _hover ? Colors.black : AppColors.iconSq,
              borderRadius: BorderRadius.circular(9),
            ),
            child:
                Icon(widget.icon, size: 19, color: const Color(0xFFE8E8E8)),
          ),
        ),
      ),
    );
  }
}

class _PortraitSlot extends StatelessWidget {
  const _PortraitSlot();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(24),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        // color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(8),
        // border: Border.all(color: const Color(0xFF2A2A2A)),
      ),
      child: Image.asset(
        'assets/photos/portrait.png',
        fit: BoxFit.cover,
        // Friendly placeholder until the photo lands on disk.
        errorBuilder: (_, __, ___) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF3A3A3A), width: 2),
                ),
                child: const Icon(Icons.person_outline,
                    size: 56, color: Color(0xFF4A4A4A)),
              ),
              const SizedBox(height: 14),
              Text(
                'Drop portrait.png at\nassets/photos/',
                textAlign: TextAlign.center,
                style: AppFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF6A6A6A),
                  letterSpacing: 1.2,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileHero extends StatelessWidget {
  const _MobileHero({required this.pad, required this.width});
  final double pad;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(pad, 36, pad, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Transform(
                alignment: Alignment.center,
                transform: Matrix4.skewX(-0.14),
                child: Text(
                  'VPA',
                  style: AppFonts.poppins(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -2,
                    color: const Color(0xFF111111),
                  ),
                ),
              ),
              const SizedBox(height: 36),
              Text(
                'Hi, I am',
                style: AppFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF1F1F1F),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Vince Patrick Alferez',
                style: AppFonts.poppins(
                  fontSize: 38,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF111111),
                  height: 1.04,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Flutter Developer',
                style: AppFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.muted,
                ),
              ),
              const SizedBox(height: 32),
              const _SocialRow(),
            ],
          ),
        ),
        // Mobile portrait — full-bleed black band. The image fills the
        // band's entire height (top + bottom touching) via BoxFit.cover
        // inside a SizedBox.expand. Horizontal padding gives the photo
        // some breathing room from the viewport edges; vertical padding
        // is zero so the photo flushes with the band's top and bottom.
        // Inlined here (not wrapped in _PortraitSlot) because the slot's
        // 24 px all-around margin would prevent that top/bottom flush.
        Container(
          width: double.infinity,
          height: 480,
          color: AppColors.panelBlack,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox.expand(
              child: Image.asset(
                'assets/photos/portrait.png',
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFF1A1A1A),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF3A3A3A),
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          Icons.person_outline,
                          size: 56,
                          color: Color(0xFF4A4A4A),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Drop portrait.png at\nassets/photos/',
                        textAlign: TextAlign.center,
                        style: AppFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF6A6A6A),
                          letterSpacing: 1.2,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
