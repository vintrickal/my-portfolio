import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../theme/app_theme.dart';

/// Shared shell for portfolio cards.
///
/// **Desktop** (≥ 900 px wide viewport): renders the 600×470 brand `canvas`
/// scaled to fit the column, plus the "Download links" footer with App
/// Store + Play Store glyphs.
///
/// **Mobile** (< 900 px): skips the scaled canvas (which shrinks the phone
/// mockup to ~87 px wide on a typical 375 px viewport) and renders a
/// vertical layout instead — brand gradient + title + tagline on top, the
/// screenshot rendered large at its natural aspect underneath. Each card
/// passes `mobileImageAsset`, `mobileTitle`, `mobileTagline` and a
/// `mobileGradient` so the mobile view stays brand-distinct.
class PortfolioCardShell extends StatelessWidget {
  const PortfolioCardShell({
    super.key,
    required this.canvas,
    required this.mobileTitle,
    required this.mobileImageAsset,
    required this.mobileGradient,
    required this.mobileTitleColor,
    this.mobileTagline,
    this.mobileTaglineColor = Colors.white70,
    this.mobileImageHasFrame = false,
    this.appStoreUrl,
    this.playStoreUrl,
    this.githubUrl,
    this.websiteUrl,
  });

  /// The 600×470 promo canvas used on desktop.
  final Widget canvas;

  /// Brand title shown above the screenshot on mobile.
  final String mobileTitle;

  /// Optional brand tagline shown under the title on mobile.
  final String? mobileTagline;

  /// Asset path for the screenshot rendered on mobile.
  final String mobileImageAsset;

  /// `true` when the asset already includes a device frame (PlateitUp!) so
  /// the shell skips the rounded-corner clip that styles raw screenshots.
  final bool mobileImageHasFrame;

  /// Brand gradient — backs the whole mobile card so identity carries over
  /// from the desktop canvas.
  final Gradient mobileGradient;

  /// Colors for title + tagline that read on the mobile gradient.
  final Color mobileTitleColor;
  final Color mobileTaglineColor;

  /// Optional store / repo / web URLs. The "Download links" footer
  /// renders one icon per non-null URL — Website, GitHub, App Store, Play
  /// Store, in that order. If all four are null, the footer falls back to
  /// dimmed Apple + Play placeholders so the card still shows the chrome.
  final String? appStoreUrl;
  final String? playStoreUrl;
  final String? githubUrl;
  final String? websiteUrl;

  /// Build the row of clickable link glyphs for the "Download links"
  /// footer. Cards that supply no URLs get the dimmed Apple + Play
  /// placeholder pair; cards that supply URLs only get icons for those.
  List<Widget> _buildLinks() {
    final entries =
        <({IconData icon, String? iconAsset, String url})>[
      if (websiteUrl != null)
        (icon: Icons.public, iconAsset: null, url: websiteUrl!),
      if (githubUrl != null)
        (icon: Icons.code, iconAsset: 'assets/icons/github.png', url: githubUrl!),
      if (appStoreUrl != null)
        (icon: Icons.apple, iconAsset: null, url: appStoreUrl!),
      if (playStoreUrl != null)
        (icon: Icons.play_arrow, iconAsset: null, url: playStoreUrl!),
    ];

    if (entries.isEmpty) {
      return const [
        _StoreIcon(icon: Icons.apple),
        SizedBox(width: 18),
        _StoreIcon(icon: Icons.play_arrow),
      ];
    }

    return [
      for (var i = 0; i < entries.length; i++) ...[
        if (i > 0) const SizedBox(width: 18),
        _StoreIcon(
          icon: entries[i].icon,
          iconAsset: entries[i].iconAsset,
          url: entries[i].url,
        ),
      ],
    ];
  }

  static const double _mobileBreak = 900;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < _mobileBreak;
    return isMobile ? _buildMobile(context) : _buildDesktop(context);
  }

  Widget _buildDesktop(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: AppColors.portfolioCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 600 / 470,
            child: LayoutBuilder(
              builder: (context, c) {
                final scale = c.maxWidth / 600;
                return ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: SizedBox(
                    width: c.maxWidth,
                    height: c.maxHeight,
                    child: OverflowBox(
                      minWidth: 600,
                      maxWidth: 600,
                      minHeight: 470,
                      maxHeight: 470,
                      alignment: Alignment.topLeft,
                      child: Transform.scale(
                        alignment: Alignment.topLeft,
                        scale: scale,
                        child: SizedBox(
                          width: 600,
                          height: 470,
                          child: canvas,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 26),
          Text(
            'Download links',
            style: AppFonts.poppins(
              fontSize: 21,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 14),
          Row(children: _buildLinks()),
        ],
      ),
    );
  }

  Widget _buildMobile(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(28, 28, 28, 24),
      decoration: BoxDecoration(
        gradient: mobileGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            mobileTitle,
            style: AppFonts.poppins(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
              color: mobileTitleColor,
              height: 1.05,
            ),
          ),
          if (mobileTagline != null) ...[
            const SizedBox(height: 6),
            Text(
              mobileTagline!,
              style: AppFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: mobileTaglineColor,
                height: 1.35,
              ),
            ),
          ],
          const SizedBox(height: 26),
          // The screenshot rendered large. Raw screenshots get wrapped in a
          // coded mobile phone frame (`_MobilePhoneFrame`) so they read as
          // iPhone-style device mockups, matching the desktop canvas look.
          // PlateitUp's asset already includes its frame, so it skips the
          // wrapper.
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 460),
              // Asset-has-frame branch (PlateitUp! / PaddleQ): render the
              // image directly with a small rounded clip. The clip is a
              // no-op on PlateitUp! since its PNG's transparent gutter
              // makes the corners invisible, but rounds PaddleQ's web
              // screenshot so it reads as an intentional card.
              // `filterQuality: high` (cubic) on both branches — keeps
              // screenshot text crisp when the source is downscaled to
              // fit the mobile card / phone frame.
              child: mobileImageHasFrame
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        mobileImageAsset,
                        fit: BoxFit.contain,
                        filterQuality: FilterQuality.high,
                        errorBuilder: _imageError,
                      ),
                    )
                  : _MobilePhoneFrame(
                      child: Image.asset(
                        mobileImageAsset,
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                        filterQuality: FilterQuality.high,
                        errorBuilder: _imageError,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 26),
          Text(
            'Download links',
            style: AppFonts.poppins(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Row(children: _buildLinks()),
        ],
      ),
    );
  }
}

/// Shared image-error placeholder used by both mobile image render paths.
Widget _imageError(BuildContext _, Object __, StackTrace? ___) => Container(
      width: 200,
      height: 360,
      color: Colors.black26,
      alignment: Alignment.center,
      child: Text(
        'Image not found',
        style: AppFonts.poppins(fontSize: 11, color: Colors.white70),
      ),
    );

/// Coded iPhone-style frame for the mobile portfolio cards — rounded dark
/// body, top notch pill, drop shadow. Aspect 9:19 so it reads as a phone
/// regardless of the screenshot's own aspect. The screen content (any
/// child widget — typically an Image.asset) is clipped to the inner radius.
class _MobilePhoneFrame extends StatelessWidget {
  const _MobilePhoneFrame({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 9 / 19,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF0A0F1E),
          borderRadius: BorderRadius.circular(36),
          boxShadow: const [
            BoxShadow(
              offset: Offset(0, 18),
              blurRadius: 36,
              color: Color.fromRGBO(0, 0, 0, 0.5),
            ),
          ],
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: child,
            ),
            // Top notch — a small dark pill centered along the top edge.
            Positioned(
              top: 8,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 72,
                  height: 18,
                  decoration: BoxDecoration(
                    color: const Color(0xFF050813),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StoreIcon extends StatefulWidget {
  const _StoreIcon({required this.icon, this.url, this.iconAsset});
  final IconData icon;

  /// When non-null, render this PNG/asset instead of `icon` — used so the
  /// GitHub entry can use the proper Octocat glyph from `assets/icons/`.
  final String? iconAsset;

  /// When null, the icon renders as a dimmed, non-interactive placeholder
  /// so cards without a published store listing still show the chrome.
  final String? url;

  @override
  State<_StoreIcon> createState() => _StoreIconState();
}

class _StoreIconState extends State<_StoreIcon> {
  bool _hover = false;

  Future<void> _open() async {
    final url = widget.url;
    if (url == null) return;
    try {
      // externalApplication on web → opens in a new tab; on desktop/mobile
      // hands off to the OS default browser.
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {
      // Silent — never crash the UI on a misformed URL.
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasUrl = widget.url != null;
    final assetPath = widget.iconAsset;
    final glyph = assetPath != null
        // White color-filter unifies the asset with the white Material
        // icons (Apple / Play) sitting next to it on the same row.
        ? ColorFiltered(
            colorFilter:
                const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            child: Image.asset(
              assetPath,
              width: 27,
              height: 27,
              fit: BoxFit.contain,
            ),
          )
        : Icon(widget.icon, size: 27, color: Colors.white);

    return MouseRegion(
      cursor: hasUrl ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: hasUrl ? (_) => setState(() => _hover = true) : null,
      onExit: hasUrl ? (_) => setState(() => _hover = false) : null,
      child: GestureDetector(
        onTap: hasUrl ? _open : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          transform: _hover
              ? Matrix4.translationValues(0, -2, 0)
              : Matrix4.identity(),
          child: Opacity(
            opacity: hasUrl ? (_hover ? 0.8 : 1) : 0.35,
            child: glyph,
          ),
        ),
      ),
    );
  }
}
