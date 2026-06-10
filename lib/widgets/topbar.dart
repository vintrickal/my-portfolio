import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Fixed top navigation: black 44px bar with nav links right-aligned and a
/// pill-shaped "CONTACT ME" CTA. Mirrors `.topbar`.
class TopBar extends StatelessWidget {
  const TopBar({super.key, required this.onJump});

  /// Section keys are: 'about', 'skills', 'portfolio', 'contact'.
  final void Function(String sectionId) onJump;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final pad = pagePadding(width);
    final isMobile = width < kMobileBreak;

    return Container(
      height: 44,
      color: AppColors.panelBlack,
      padding: EdgeInsets.symmetric(horizontal: pad),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (!isMobile) ...[
            _NavLink('About me', onTap: () => onJump('about')),
            SizedBox(width: clampVw(width, 22, 0.03, 46)),
            _NavLink('Skills', onTap: () => onJump('skills')),
            SizedBox(width: clampVw(width, 22, 0.03, 46)),
            _NavLink('Portfolio', onTap: () => onJump('portfolio')),
            SizedBox(width: clampVw(width, 22, 0.03, 46)),
          ],
          _ContactButton(onTap: () => onJump('contact')),
        ],
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink(this.label, {required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          widget.label,
          style: AppFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
            color: _hover ? const Color(0xFFBDBDBD) : Colors.white,
          ),
        ),
      ),
    );
  }
}

class _ContactButton extends StatefulWidget {
  const _ContactButton({required this.onTap});
  final VoidCallback onTap;

  @override
  State<_ContactButton> createState() => _ContactButtonState();
}

class _ContactButtonState extends State<_ContactButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          transform: Matrix4.translationValues(0, _hover ? -1 : 0, 0),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 11),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(999),
            boxShadow: _hover
                ? [
                    const BoxShadow(
                      blurRadius: 18,
                      offset: Offset(0, 6),
                      color: Color.fromRGBO(0, 0, 0, 0.25),
                    ),
                  ]
                : null,
          ),
          child: Text(
            'CONTACT ME',
            style: AppFonts.poppins(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color: const Color(0xFF111111),
            ),
          ),
        ),
      ),
    );
  }
}
