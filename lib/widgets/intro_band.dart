import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// "PROFESSIONAL SUMMARY" black band — title + body paragraph, with a huge
/// translucent "PS" watermark bottom-right.
class IntroBand extends StatelessWidget {
  const IntroBand({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final pad = pagePadding(width);

    return Container(
      color: AppColors.bandBlack,
      padding: EdgeInsets.fromLTRB(pad, 54, pad, 64),
      child: ClipRect(
        child: Stack(
          children: [
            // Watermark "PS" (Professional Summary).
            Positioned(
              right: width * 0.01,
              bottom: -(width * 0.30) * 0.26,
              child: IgnorePointer(
                child: Text(
                  'PS',
                  style: _hollowPoppins(
                    fontSize: (width * 0.30).clamp(220, 420),
                  ),
                ),
              ),
            ),
            // Left-anchored content. Width expanded from the original 640px
            // so the paragraph breathes across the band; capped so it never
            // collides with the giant "PS" watermark on the right.
            Align(
              alignment: AlignmentDirectional.topStart,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: (width * 0.62).clamp(420.0, 980.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'PROFESSIONAL SUMMARY',
                      style: AppFonts.poppins(
                        fontSize: clampVw(width, 18, 0.017, 22),
                        fontWeight: FontWeight.w700,
                        letterSpacing: 4,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Results-driven Flutter Developer with 5+ years of software '
                      'development experience specializing in cross-platform mobile '
                      'applications, web applications, and backend API development. '
                      'Proven expertise in Bloc/Cubit architecture, real-time '
                      'communication systems, Firebase integration, and RESTful API '
                      'design. Strong track record of delivering production-ready '
                      'applications with 4.5+ star ratings on app stores. Skilled in '
                      'agile development, cross-functional collaboration, and '
                      'optimizing application performance. Seeking to leverage '
                      'technical expertise and problem-solving abilities to '
                      'contribute to innovative software projects.',
                      style: AppFonts.lato(
                        fontSize: 13.5,
                        height: 1.85,
                        color: const Color(0xFF9D9D9D),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Outlined-stroke poppins display style for the watermark.
/// CSS uses -webkit-text-stroke; Flutter approximates with a thin paint stroke.
TextStyle _hollowPoppins({required double fontSize}) {
  // Build a Paint that draws only the outline.
  final stroke = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2
    ..color = Colors.white.withValues(alpha: 0.05);
  return AppFonts.poppins(
    fontSize: fontSize,
    fontWeight: FontWeight.w800,
    letterSpacing: -10,
    height: 0.8,
  ).copyWith(foreground: stroke);
}
