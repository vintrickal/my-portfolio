import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'widgets/about_section.dart';
import 'widgets/contact_section.dart';
import 'widgets/footer_section.dart';
import 'widgets/hero_section.dart';
import 'widgets/intro_band.dart';
import 'widgets/portfolio_section.dart';
import 'widgets/skills_section.dart';
import 'widgets/topbar.dart';

void main() => runApp(const MyPortfolioApp());

class MyPortfolioApp extends StatelessWidget {
  const MyPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vince Patrick Alferez — Front-end Developer / UI Designer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.grayBg,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.ink),
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: AppColors.ink,
        ),
      ),
      home: const PortfolioPage(),
    );
  }
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scroll = ScrollController();
  final _heroKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _portfolioKey = GlobalKey();
  final _contactKey = GlobalKey();

  void _jumpTo(String id) {
    final key = switch (id) {
      'home' => _heroKey,
      'about' => _aboutKey,
      'skills' => _skillsKey,
      'portfolio' => _portfolioKey,
      'contact' => _contactKey,
      _ => _heroKey,
    };
    final ctx = key.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Scrollable content sits beneath the fixed top bar (44px).
          SingleChildScrollView(
            controller: _scroll,
            child: Column(
              // Stretch so each section's background fills the full viewport
              // width instead of shrink-wrapping to its inner content.
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 44), // clears fixed topbar
                KeyedSubtree(key: _heroKey, child: const HeroSection()),
                const IntroBand(),
                KeyedSubtree(
                  key: _aboutKey,
                  child: AboutSection(onExplore: () => _jumpTo('skills')),
                ),
                KeyedSubtree(key: _skillsKey, child: const SkillsSection()),
                KeyedSubtree(
                  key: _portfolioKey,
                  child: const PortfolioSection(),
                ),
                KeyedSubtree(key: _contactKey, child: const ContactSection()),
                FooterSection(onBackToTop: () => _jumpTo('home')),
              ],
            ),
          ),
          // Fixed top bar.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: TopBar(onJump: _jumpTo),
          ),
        ],
      ),
    );
  }
}
