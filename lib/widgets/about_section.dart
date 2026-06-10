import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'common/section_box.dart';

/// About-me section: boxed title, lead paragraph, "Explore" CTA,
/// ornament dividers and 3 service cards (Design / Development / Maintenance).
class AboutSection extends StatelessWidget {
  const AboutSection({super.key, required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final pad = pagePadding(width);

    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0, -0.44),
          radius: 1.1,
          colors: [Color(0xFFF4F4F4), Color(0xFFE2E2E2), Color(0xFFCFCFCF)],
          stops: [0.0, 0.45, 1.0],
        ),
      ),
      padding: EdgeInsets.fromLTRB(pad, 84, pad, 70),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            children: [
              const SectionBox(text: 'About me'),
              const SizedBox(height: 34),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: Text(
                  'Flutter Developer with 5+ years building cross-platform mobile '
                  'and web applications. I specialize in shipping production-ready '
                  'apps backed by Bloc/Cubit architecture, real-time communication, '
                  'and clean Firebase and RESTful API integrations — currently '
                  'architecting the BIOND EOC emergency response platform for '
                  'Davao City.',
                  textAlign: TextAlign.center,
                  style: AppFonts.lato(
                    fontSize: 12.5,
                    height: 1.8,
                    color: const Color(0xFF6F6F6F),
                  ),
                ),
              ),
              const SizedBox(height: 34),
              _ExploreButton(onTap: onExplore),
              const Ornament(),
              _Services(width: width),
              const Ornament(),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExploreButton extends StatefulWidget {
  const _ExploreButton({required this.onTap});
  final VoidCallback onTap;

  @override
  State<_ExploreButton> createState() => _ExploreButtonState();
}

class _ExploreButtonState extends State<_ExploreButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 1, height: 26, color: AppColors.muted),
            const SizedBox(width: 18),
            Text(
              'EXPLORE',
              style: AppFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 2.5,
                color: _hover ? Colors.black : const Color(0xFF262626),
              ),
            ),
            const SizedBox(width: 18),
            Container(width: 1, height: 26, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}

class _Services extends StatelessWidget {
  const _Services({required this.width});
  final double width;

  @override
  Widget build(BuildContext context) {
    final stacked = width < kSmallBreak;
    final design = _ServiceCard(
      icon: Icons.edit_outlined,
      title: 'Design',
      body:
          'Mobile UI/UX design with a focus on intuitive, user-friendly '
          'interfaces. From wireframing in Figma to building responsive Flutter '
          'layouts and modeling Firebase data structures for low-latency reads.',
    );
    final dev = _ServiceCard(
      icon: Icons.code,
      title: 'Development',
      body:
          'Cross-platform mobile and web apps with Flutter and Dart, paired '
          'with C# .NET backends and RESTful APIs. Bloc/Cubit architecture, '
          'Firebase, and Agora real-time video/audio integrations — apps '
          'shipped to 4.5★+ on the stores.',
    );
    final maint = _ServiceCard(
      icon: Icons.build_outlined,
      title: 'Maintenance',
      body:
          'I keep production apps healthy long after launch — 12+ months of '
          'bug fixes and dependency updates, 20+ client-requested features '
          'delivered, and performance tuning that cut API calls by 60% and '
          'load times by 40%.',
    );

    if (stacked) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          design,
          const SizedBox(height: 30),
          dev,
          const SizedBox(height: 30),
          maint,
        ],
      );
    }
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: design),
            const SizedBox(width: 48),
            Expanded(child: dev),
          ],
        ),
        const SizedBox(height: 36),
        Center(
          child: FractionallySizedBox(
            widthFactor: 0.5,
            child: maint,
          ),
        ),
      ],
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.body,
  });
  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: -14,
          top: -12,
          child: Icon(icon, size: 34, color: const Color(0xFFC6C6C6)),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title.toUpperCase(),
                style: AppFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2.5,
                  color: const Color(0xFF1C1C1C),
                ),
              ),
              const SizedBox(height: 12),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 255),
                child: Text(
                  body,
                  style: AppFonts.lato(
                    fontSize: 11,
                    height: 1.75,
                    color: const Color(0xFF8C8C8C),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
