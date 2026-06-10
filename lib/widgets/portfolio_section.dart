import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'common/section_box.dart';
import 'portfolio_cards/biondeoc_card.dart';
import 'portfolio_cards/biondeocadmin_card.dart';
import 'portfolio_cards/feast_card.dart';
import 'portfolio_cards/knocard_card.dart';
import 'portfolio_cards/lanaoeoc_card.dart';
import 'portfolio_cards/lanaoeocadmin_card.dart';
import 'portfolio_cards/paddleq_card.dart';

/// Dark-themed portfolio gallery: outlined "Portfolio" title, filter tabs
/// (All / Mobile Applications / Web Applications) and a two-column grid of
/// project cards. Each card declares which categories it belongs to via
/// `cat: {'mobile', 'web'}` etc.
class PortfolioSection extends StatefulWidget {
  const PortfolioSection({super.key});

  @override
  State<PortfolioSection> createState() => _PortfolioSectionState();
}

class _PortfolioSectionState extends State<PortfolioSection> {
  String _filter = 'all';

  // Four mobile projects (PlateitUp!, The Feast, BiondEOC, LanaoEOC) and
  // three web projects (PaddleQ, BiondEOC Admin, LanaoEOC Admin).
  static const _cards = <_ProjectCard>[
    _ProjectCard(cat: {'mobile'}, builder: _buildFeast),
    _ProjectCard(cat: {'mobile'}, builder: _buildKnoCard),
    _ProjectCard(cat: {'mobile'}, builder: _buildBiondeoc),
    _ProjectCard(cat: {'mobile'}, builder: _buildLanaoeoc),
    _ProjectCard(cat: {'web'}, builder: _buildPaddleq),
    _ProjectCard(cat: {'web'}, builder: _buildBiondeocAdmin),
    _ProjectCard(cat: {'web'}, builder: _buildLanaoeocAdmin),
  ];

  static Widget _buildFeast(BuildContext _) => const FeastCard();
  static Widget _buildKnoCard(BuildContext _) => const KnoCard();
  static Widget _buildBiondeoc(BuildContext _) => const BiondeocCard();
  static Widget _buildLanaoeoc(BuildContext _) => const LanaoeocCard();
  static Widget _buildPaddleq(BuildContext _) => const PaddleqCard();
  static Widget _buildBiondeocAdmin(BuildContext _) =>
      const BiondeocAdminCard();
  static Widget _buildLanaoeocAdmin(BuildContext _) =>
      const LanaoeocAdminCard();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final pad = pagePadding(width);
    final isStacked = width < 900;

    final visible =
        _cards.where((c) => _filter == 'all' || c.cat.contains(_filter));

    return Container(
      color: AppColors.portfolioBg,
      padding: EdgeInsets.fromLTRB(pad, 42, pad, 80),
      child: Column(
        children: [
          const SectionBox(
            text: 'Portfolio',
            borderColor: Colors.white,
            textColor: Colors.white,
          ),
          const SizedBox(height: 42),
          _Tabs(
            current: _filter,
            onChange: (f) => setState(() => _filter = f),
          ),
          const SizedBox(height: 54),
          // 2-per-row grid on desktop, stacked 1-per-row on mobile. Max
          // grid width bumped from 1600 → 1700 so the two cards per row
          // get plenty of pixel real estate. The parent Column still
          // centers this ConstrainedBox.
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: (width * 0.92).clamp(560.0, 1700.0),
            ),
            child: isStacked
                ? Column(
                    children: [
                      for (final c in visible) ...[
                        c.builder(context),
                        const SizedBox(height: 42),
                      ],
                    ],
                  )
                : LayoutBuilder(
                    builder: (context, c) {
                      const gap = 56.0;
                      final cardWidth = (c.maxWidth - gap) / 2;
                      return Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: [
                          for (final card in visible)
                            SizedBox(
                              width: cardWidth,
                              child: card.builder(context),
                            ),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _ProjectCard {
  const _ProjectCard({required this.cat, required this.builder});
  final Set<String> cat;
  final WidgetBuilder builder;
}

class _Tabs extends StatelessWidget {
  const _Tabs({required this.current, required this.onChange});
  final String current;
  final ValueChanged<String> onChange;

  @override
  Widget build(BuildContext context) {
    // Under ~600 px viewport the long labels "Mobile Applications" / "Web
    // Applications" would overflow the tab row. Shorten to "Mobile" /
    // "Web" on compact screens so the underlined tabs still fit cleanly.
    final isCompact = MediaQuery.sizeOf(context).width < 600;
    final options = <(String, String)>[
      ('all', 'All'),
      ('mobile', isCompact ? 'Mobile' : 'Mobile Applications'),
      ('web', isCompact ? 'Web' : 'Web Applications'),
    ];
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 760),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.white.withValues(alpha: 0.16)),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final (id, label) in options)
              _TabButton(
                label: label,
                active: current == id,
                onTap: () => onChange(id),
              ),
          ],
        ),
      ),
    );
  }
}

class _TabButton extends StatefulWidget {
  const _TabButton({
    required this.label,
    required this.active,
    required this.onTap,
  });
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_TabButton> createState() => _TabButtonState();
}

class _TabButtonState extends State<_TabButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final color = widget.active
        ? Colors.white
        : (_hover ? const Color(0xFFCFCFCF) : const Color(0xFF7C7C7C));
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          padding: const EdgeInsets.fromLTRB(2, 0, 2, 16),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: widget.active ? Colors.white : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            widget.label.toUpperCase(),
            style: AppFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 2,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}
