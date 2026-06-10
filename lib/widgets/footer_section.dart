import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Black footer: "BACK TO TOP" with up-chevron, social row, copyright line.
class FooterSection extends StatelessWidget {
  const FooterSection({super.key, required this.onBackToTop});

  final VoidCallback onBackToTop;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final pad = pagePadding(width);

    return Container(
      color: const Color(0xFF141414),
      padding: EdgeInsets.fromLTRB(pad, 36, pad, 30),
      child: Column(
        children: [
          _BackToTop(onTap: onBackToTop),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              _FooterSocial(icon: Icons.facebook),
              SizedBox(width: 18),
              _FooterSocial(icon: Icons.business_center_outlined),
              SizedBox(width: 18),
              _FooterSocial(icon: Icons.camera_alt_outlined),
              SizedBox(width: 18),
              _FooterSocial(icon: Icons.mail_outline),
            ],
          ),
          const SizedBox(height: 26),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '@2026 ',
                  style: AppFonts.lato(
                    fontSize: 12.5,
                    color: const Color(0xFFBDBDBD),
                  ),
                ),
                TextSpan(
                  text: 'Vince Patrick Alferez',
                  style: AppFonts.lato(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                TextSpan(
                  text: ' All Rights Reserved.',
                  style: AppFonts.lato(
                    fontSize: 12.5,
                    color: const Color(0xFFBDBDBD),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BackToTop extends StatefulWidget {
  const _BackToTop({required this.onTap});
  final VoidCallback onTap;

  @override
  State<_BackToTop> createState() => _BackToTopState();
}

class _BackToTopState extends State<_BackToTop> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              transform: Matrix4.translationValues(0, _hover ? -3 : 0, 0),
              child: const Icon(
                Icons.keyboard_arrow_up,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(height: 9),
            Text(
              'BACK TO TOP',
              style: AppFonts.poppins(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 3,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FooterSocial extends StatefulWidget {
  const _FooterSocial({required this.icon});
  final IconData icon;

  @override
  State<_FooterSocial> createState() => _FooterSocialState();
}

class _FooterSocialState extends State<_FooterSocial> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        transform: Matrix4.translationValues(0, _hover ? -2 : 0, 0),
        child: Opacity(
          opacity: _hover ? 0.6 : 1,
          child: Icon(widget.icon, color: Colors.white, size: 24),
        ),
      ),
    );
  }
}
