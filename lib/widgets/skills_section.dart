import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'common/section_box.dart';

/// Skills section: boxed title, seven labeled grids covering Mobile / Web /
/// Backend / Databases / Cloud & Services / Tools & Technologies / Soft
/// Skills. Mixes coloured devicon SVGs (from jsdelivr) with Flutter
/// Material Icons for items that don't have a brand glyph.
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  // ============ Mobile Development ============
  // Flutter / Dart / XCode / Android Studio use Material Icons with
  // brand-accurate colors — the devicon SVG URLs for these four 404 on
  // jsdelivr (devicon doesn't ship them with the same naming).
  static const _mobile = <_Skill>[
    _Skill.asset('Flutter', 'assets/icons/flutter.png'),
    _Skill.asset('Dart', 'assets/icons/dart.png'),
    _Skill.asset('Cubit', 'assets/icons/cubit.png'),
    _Skill.asset('XCode', 'assets/icons/xcode.png'),
    _Skill.material('Android\nStudio', Icons.android, color: Color(0xFF3DDC84)),
  ];

  // ============ Web Development ============
  static const _web = <_Skill>[
    _Skill.asset('Flutter Web', 'assets/icons/flutter.png'),
    _Skill.asset('FlutterFlow', 'assets/icons/flutterflow.png'),
    _Skill.asset('HTML5', 'assets/icons/html5.png'),
    _Skill.asset('CSS3', 'assets/icons/css3.png'),
  ];

  // ============ Backend Development ============
  static const _backend = <_Skill>[
    _Skill.asset('C#', 'assets/icons/csharp.png'),
    _Skill.asset('.NET', 'assets/icons/dotnet.png'),
    _Skill.asset('ASP.NET', 'assets/icons/aspdotnet.png'),
    _Skill.asset('REST API', 'assets/icons/restapi.png'),
  ];

  // ============ Databases ============
  static const _databases = <_Skill>[
    _Skill.asset('MySQL', 'assets/icons/mysql.png'),
    _Skill.asset('SQLite', 'assets/icons/sqlite.png'),
    _Skill.asset(
      'SQL Server',
      'assets/icons/sqlserver.png',
    ),
  ];

  // ============ Cloud & Services ============
  static const _cloud = <_Skill>[
    _Skill.asset('Firebase', 'assets/icons/firebase.png'),
    _Skill.asset('Agora', 'assets/icons/agora.png'),
    _Skill.asset('Twilio', 'assets/icons/twilio.png'),
  ];

  // ============ Tools & Technologies ============
  static const _tools = <_Skill>[
    _Skill.asset('Git', 'assets/icons/git.png'),
    _Skill.asset('GitHub', 'assets/icons/github.png'),
    _Skill.asset('JIRA', 'assets/icons/jira.png'),
    _Skill.asset('Trello', 'assets/icons/trello.png'),
    _Skill.asset('VS Code', 'assets/icons/vscode.png'),
    _Skill.asset('Figma', 'assets/icons/figma.png'),
    _Skill.asset('Postman', 'assets/icons/postman.png'),
  ];

  // ============ Soft Skills ============
  static const _soft = <_Skill>[
    _Skill.material('Leadership', Icons.groups_outlined),
    _Skill.material('Critical\nThinking', Icons.psychology_outlined),
    _Skill.material('Agile', Icons.loop),
    _Skill.material('Problem\nSolving', Icons.lightbulb_outline),
    _Skill.material('Flexibility', Icons.swap_horiz),
    _Skill.material('Time\nManagement', Icons.schedule_outlined),
    _Skill.material('Attention\nto Detail', Icons.search),
    _Skill.material('Communication', Icons.translate),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final pad = pagePadding(width);

    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0, -0.64),
          radius: 1.1,
          colors: [Color(0xFFF4F4F4), Color(0xFFE0E0E0), Color(0xFFCCCCCC)],
          stops: [0.0, 0.55, 1.0],
        ),
      ),
      padding: EdgeInsets.fromLTRB(pad, 78, pad, 92),
      child: Center(
        child: ConstrainedBox(
          // Wider than the original 392 px to fit the seven richer groups
          // without feeling cramped, but still narrow enough that the
          // section reads as a compact resume block.
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            children: const [
              SectionBox(text: 'Skills'),
              SizedBox(height: 50),
              _SkillGroup(label: 'Mobile Development', skills: _mobile),
              SizedBox(height: 38),
              _SkillGroup(label: 'Web Development', skills: _web),
              SizedBox(height: 38),
              _SkillGroup(label: 'Backend Development', skills: _backend),
              SizedBox(height: 38),
              _SkillGroup(label: 'Databases', skills: _databases),
              SizedBox(height: 38),
              _SkillGroup(label: 'Cloud & Services', skills: _cloud),
              SizedBox(height: 38),
              _SkillGroup(label: 'Tools & Technologies', skills: _tools),
              SizedBox(height: 38),
              _SkillGroup(label: 'Soft Skills', skills: _soft),
            ],
          ),
        ),
      ),
    );
  }
}

/// One skill tile descriptor — either a colored devicon SVG fetched from
/// jsdelivr, a circle-flag SVG, or a built-in Material `IconData`. Made
/// `const`-constructible via named constructors so the whole skill list
/// can sit in a `const` literal.
class _Skill {
  const _Skill.devicon(this.label, String path)
      : iconPath = path,
        assetPath = null,
        icon = null,
        color = null;

  const _Skill.asset(this.label, String path)
      : iconPath = null,
        assetPath = path,
        icon = null,
        color = null;

  const _Skill.material(this.label, IconData iconData, {this.color})
      : iconPath = null,
        assetPath = null,
        icon = iconData;

  final String label;
  final String? iconPath;
  final String? assetPath;
  final IconData? icon;
  final Color? color;
}

class _SkillGroup extends StatelessWidget {
  const _SkillGroup({required this.label, required this.skills});
  final String label;
  final List<_Skill> skills;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${label.toUpperCase()}:',
          style: AppFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.5,
            color: const Color(0xFF1C1C1C),
          ),
        ),
        const SizedBox(height: 24),
        // Wrap (vs fixed-column grid) so groups with 3 / 4 / 5 / 7 / 8
        // skills all flow naturally without orphaned empty cells.
        Wrap(
          spacing: 18,
          runSpacing: 26,
          children: [for (final s in skills) _SkillTile(skill: s)],
        ),
      ],
    );
  }
}

class _SkillTile extends StatefulWidget {
  const _SkillTile({required this.skill});
  final _Skill skill;

  @override
  State<_SkillTile> createState() => _SkillTileState();
}

class _SkillTileState extends State<_SkillTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.skill;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: SizedBox(
        width: 78,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              transform: _hover
                  ? Matrix4.translationValues(0, -3, 0)
                  : Matrix4.identity(),
              child: SizedBox(
                height: 46,
                child: _buildIcon(s),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              s.label,
              textAlign: TextAlign.center,
              style: AppFonts.poppins(
                fontSize: 9.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.8,
                color: const Color(0xFF3A3A3A),
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon(_Skill s) {
    // Built-in Material Icon — used for abstract concepts (soft skills,
    // REST API, FlutterFlow, Agora, Twilio) where no brand glyph fits.
    if (s.icon != null) {
      return Icon(
        s.icon,
        size: 42,
        color: s.color ?? const Color(0xFF1F1F1F),
      );
    }
    if (s.assetPath != null) {
      return Image.asset(
        s.assetPath!,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => const Icon(
          Icons.image_not_supported_outlined,
          size: 28,
          color: Color(0xFF9A9A9A),
        ),
      );
    }
    return Image.network(
      'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/${s.iconPath}',
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => const Icon(
        Icons.code,
        size: 32,
        color: Color(0xFF6F6F6F),
      ),
    );
  }
}
