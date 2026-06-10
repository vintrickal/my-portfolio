import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';
import 'common/section_box.dart';

const _contactEmail = 'vincepatrickalferez@gmail.com';

/// Contact form with the signature ⎍-shaped border on each field
/// (top-corner ticks + left/right/bottom borders, top edge open).
///
/// Submit composes a pre-filled email and hands it to the OS / browser via
/// `mailto:` — no backend required, works the same on web, desktop, mobile.
class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _message = TextEditingController();
  late final TapGestureRecognizer _emailTap;
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _emailTap = TapGestureRecognizer()..onTap = _openMailto;
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _message.dispose();
    _emailTap.dispose();
    super.dispose();
  }

  Future<void> _openMailto() async {
    final uri = Uri.parse('mailto:$_contactEmail');
    try {
      await launchUrl(uri);
    } catch (_) {
      // Silent — the form-submit path covers the visible error reporting.
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _sending = true);

    final name = _name.text.trim();
    final subject = 'Portfolio contact — $name';
    final body = [
      'Name: $name',
      'Email: ${_email.text.trim()}',
      'Phone: ${_phone.text.trim().isEmpty ? "—" : _phone.text.trim()}',
      '',
      _message.text.trim(),
    ].join('\n');

    final uri = Uri.parse(
      'mailto:$_contactEmail'
      '?subject=${Uri.encodeComponent(subject)}'
      '&body=${Uri.encodeComponent(body)}',
    );

    var launched = false;
    String? error;
    try {
      launched = await launchUrl(uri);
    } catch (e) {
      error = e.toString();
    }

    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    if (launched) {
      messenger.showSnackBar(const SnackBar(
        content: Text('Opening your email client…'),
        duration: Duration(seconds: 3),
      ));
      _formKey.currentState!.reset();
      _name.clear();
      _email.clear();
      _phone.clear();
      _message.clear();
    } else {
      messenger.showSnackBar(SnackBar(
        content: Text(
          error != null
              ? 'Couldn\'t open email client. Reach me at $_contactEmail'
              : 'No email client found. Reach me at $_contactEmail',
        ),
        duration: const Duration(seconds: 5),
      ));
    }
    setState(() => _sending = false);
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Required' : null;

  String? _validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'Required';
    final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());
    return ok ? null : 'Invalid email';
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final pad = pagePadding(width);

    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0, -0.6),
          radius: 1.1,
          colors: [Color(0xFFF6F6F6), Color(0xFFE6E6E6), Color(0xFFD2D2D2)],
          stops: [0, 0.46, 1],
        ),
      ),
      padding: EdgeInsets.fromLTRB(pad, 80, pad, 92),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 660),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SectionBox(text: 'Contact'),
                const SizedBox(height: 40),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(
                          text: 'Open to Flutter roles, freelance mobile '
                              'builds, and cross-platform collaborations. '
                              'Based in Davao City, available for both '
                              'remote and on-site engagements. Drop your '
                              'details below or reach me directly at ',
                        ),
                        TextSpan(
                          text: _contactEmail,
                          recognizer: _emailTap,
                          style: AppFonts.lato(
                            fontSize: 12.5,
                            height: 1.8,
                            color: const Color(0xFF1A1A1A),
                            fontWeight: FontWeight.w700,
                          ).copyWith(decoration: TextDecoration.underline),
                        ),
                        const TextSpan(
                          text: ' — I typically respond within a day.',
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                    style: AppFonts.lato(
                      fontSize: 12.5,
                      height: 1.8,
                      color: const Color(0xFF6F6F6F),
                    ),
                  ),
                ),
                const Ornament(),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Column(
                    children: [
                      _CfField(
                        hint: 'Enter your name*',
                        controller: _name,
                        validator: _required,
                      ),
                      const SizedBox(height: 30),
                      _CfField(
                        hint: 'Enter your email*',
                        controller: _email,
                        keyboardType: TextInputType.emailAddress,
                        validator: _validateEmail,
                      ),
                      const SizedBox(height: 30),
                      _CfField(
                        hint: 'Phone number',
                        controller: _phone,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 30),
                      _CfField(
                        hint: 'Your message*',
                        controller: _message,
                        multiline: true,
                        validator: _required,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 42),
                _SubmitButton(
                  onTap: _sending ? null : _submit,
                  busy: _sending,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CfField extends StatelessWidget {
  const _CfField({
    required this.hint,
    required this.controller,
    this.multiline = false,
    this.keyboardType,
    this.validator,
  });
  final String hint;
  final TextEditingController controller;
  final bool multiline;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _OpenTopBorderPainter(),
      child: TextFormField(
        controller: controller,
        validator: validator,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        keyboardType: keyboardType ??
            (multiline ? TextInputType.multiline : TextInputType.text),
        maxLines: multiline ? 5 : 1,
        minLines: multiline ? 5 : 1,
        style: AppFonts.poppins(
          fontSize: 11,
          color: AppColors.ink,
          letterSpacing: 1.5,
        ),
        decoration: InputDecoration(
          hintText: hint.toUpperCase(),
          hintStyle: AppFonts.poppins(
            fontSize: 11,
            color: AppColors.muted,
            letterSpacing: 1.5,
          ),
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          focusedErrorBorder: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 14,
            vertical: multiline ? 18 : 12,
          ),
          isDense: true,
          errorStyle: AppFonts.poppins(
            fontSize: 10,
            color: const Color(0xFFB00020),
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}

/// Mimics the CSS `.cf-field` border: left/right/bottom solid + two 16px
/// ticks at the top corners, leaving the middle of the top edge open.
class _OpenTopBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF161616)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final w = size.width;
    final h = size.height;
    // Left vertical.
    canvas.drawLine(const Offset(0, 0), Offset(0, h), paint);
    // Right vertical.
    canvas.drawLine(Offset(w, 0), Offset(w, h), paint);
    // Bottom horizontal.
    canvas.drawLine(Offset(0, h), Offset(w, h), paint);
    // Top-left tick.
    canvas.drawLine(const Offset(0, 0), const Offset(16, 0), paint);
    // Top-right tick.
    canvas.drawLine(Offset(w - 16, 0), Offset(w, 0), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _SubmitButton extends StatefulWidget {
  const _SubmitButton({required this.onTap, this.busy = false});
  final VoidCallback? onTap;
  final bool busy;

  @override
  State<_SubmitButton> createState() => _SubmitButtonState();
}

class _SubmitButtonState extends State<_SubmitButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final disabled = widget.onTap == null;
    return MouseRegion(
      cursor:
          disabled ? SystemMouseCursors.forbidden : SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Opacity(
          opacity: disabled ? 0.4 : (_hover ? 0.55 : 1),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 1.5, height: 26, color: const Color(0xFF161616)),
              const SizedBox(width: 20),
              if (widget.busy) ...[
                const SizedBox(
                  width: 12,
                  height: 12,
                  child: CircularProgressIndicator(
                    strokeWidth: 1.6,
                    color: Color(0xFF161616),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Text(
                widget.busy ? 'SENDING…' : 'SUBMIT',
                style: AppFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 3,
                  color: const Color(0xFF161616),
                ),
              ),
              const SizedBox(width: 20),
              Container(width: 1.5, height: 26, color: const Color(0xFF161616)),
            ],
          ),
        ),
      ),
    );
  }
}
