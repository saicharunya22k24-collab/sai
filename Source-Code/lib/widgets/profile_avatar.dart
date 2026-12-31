import 'package:material_ui/material_ui.dart';

import '../providers/user_profile_controller.dart';

/// Palette preset for each offline vector profile picture option.
class _AvatarStyle {
  const _AvatarStyle({
    required this.backgroundStart,
    required this.backgroundEnd,
    required this.shirtColor,
    required this.hairColor,
    required this.skinColor,
    required this.accentColor,
    this.isMonogram = false,
  });

  final Color backgroundStart;
  final Color backgroundEnd;
  final Color shirtColor;
  final Color hairColor;
  final Color skinColor;
  final Color accentColor;
  final bool isMonogram;
}

const List<_AvatarStyle> _avatarStyles = [
  _AvatarStyle(
    backgroundStart: Color(0xFF0E7C86),
    backgroundEnd: Color(0xFF47C1BF),
    shirtColor: Color(0xFF0B4F56),
    hairColor: Color(0xFF1F2A30),
    skinColor: Color(0xFFF3C9A5),
    accentColor: Color(0xFFD6F6F5),
  ),
  _AvatarStyle(
    backgroundStart: Color(0xFF1B6CA8),
    backgroundEnd: Color(0xFF63B3ED),
    shirtColor: Color(0xFF164266),
    hairColor: Color(0xFF3E2723),
    skinColor: Color(0xFFE0AB82),
    accentColor: Color(0xFFDCEFFF),
  ),
  _AvatarStyle(
    backgroundStart: Color(0xFF1E8465),
    backgroundEnd: Color(0xFF5DD3A4),
    shirtColor: Color(0xFF11523E),
    hairColor: Color(0xFF231F20),
    skinColor: Color(0xFFC98C63),
    accentColor: Color(0xFFD9FCEB),
  ),
  _AvatarStyle(
    backgroundStart: Color(0xFF5B4BB7),
    backgroundEnd: Color(0xFF9F8CEB),
    shirtColor: Color(0xFF382A7E),
    hairColor: Color(0xFF2C1E18),
    skinColor: Color(0xFFF5D0B5),
    accentColor: Color(0xFFEDE8FF),
  ),
  _AvatarStyle(
    backgroundStart: Color(0xFFC46D2D),
    backgroundEnd: Color(0xFFF0AD64),
    shirtColor: Color(0xFF7D3E12),
    hairColor: Color(0xFF1D1917),
    skinColor: Color(0xFFAC7049),
    accentColor: Color(0xFFFFEEDB),
  ),
  _AvatarStyle(
    backgroundStart: Color(0xFF177B86),
    backgroundEnd: Color(0xFF1D4E89),
    shirtColor: Color(0xFF0E4B5A),
    hairColor: Color(0xFF1F2933),
    skinColor: Color(0xFFF3C9A5),
    accentColor: Color(0xFFFFFFFF),
    isMonogram: true,
  ),
];

/// Crisp offline circular profile picture with optional glowing ring and Pro styling.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.profile,
    this.size = 96,
    this.showRing = true,
    this.isPremium = false,
  });

  final UserProfile profile;
  final double size;
  final bool showRing;
  final bool isPremium;

  @override
  Widget build(BuildContext context) {
    final index = profile.avatarIndex.clamp(0, _avatarStyles.length - 1);
    final style = _avatarStyles[index];
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final ringWidth = showRing ? (size >= 72 ? 3.5 : 2.0) : 0.0;
    final gap = showRing ? (size >= 72 ? 4.0 : 2.0) : 0.0;

    final innerAvatar = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [style.backgroundStart, style.backgroundEnd],
        ),
      ),
      child: ClipOval(
        child: style.isMonogram
            ? Center(
                child: Text(
                  profile.initials,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: size * 0.36,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
              )
            : CustomPaint(
                size: Size.square(size),
                painter: _PortraitPainter(style: style, variant: index),
              ),
      ),
    );

    if (!showRing) return innerAvatar;

    final ringColors = isPremium
        ? const [Color(0xFFF4C152), Color(0xFFD08D1A), Color(0xFFF9DC89)]
        : [theme.colorScheme.primary, theme.colorScheme.tertiary];

    return Container(
      padding: EdgeInsets.all(ringWidth),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: ringColors,
        ),
        boxShadow: [
          BoxShadow(
            color: (isPremium ? const Color(0xFFD08D1A) : theme.colorScheme.primary)
                .withValues(alpha: isDark ? 0.34 : 0.25),
            blurRadius: size >= 72 ? 24 : 10,
            offset: Offset(0, size >= 72 ? 10 : 4),
          ),
        ],
      ),
      child: Container(
        padding: EdgeInsets.all(gap),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: theme.scaffoldBackgroundColor,
        ),
        child: innerAvatar,
      ),
    );
  }
}

class _PortraitPainter extends CustomPainter {
  const _PortraitPainter({required this.style, required this.variant});

  final _AvatarStyle style;
  final int variant;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Subtle light bubble accent behind portrait
    canvas.drawCircle(
      Offset(w * 0.24, h * 0.22),
      w * 0.14,
      Paint()..color = style.accentColor.withValues(alpha: 0.22),
    );
    canvas.drawCircle(
      Offset(w * 0.78, h * 0.28),
      w * 0.08,
      Paint()..color = style.accentColor.withValues(alpha: 0.18),
    );

    // Shoulders / shirt
    final shoulderPath = Path()
      ..moveTo(w * 0.12, h * 1.05)
      ..quadraticBezierTo(w * 0.16, h * 0.68, w * 0.50, h * 0.66)
      ..quadraticBezierTo(w * 0.84, h * 0.68, w * 0.88, h * 1.05)
      ..close();
    canvas.drawPath(shoulderPath, Paint()..color = style.shirtColor);

    // Small water-drop lapel pin accent
    final pinCenter = Offset(w * 0.62, h * 0.80);
    final pinPath = Path()
      ..moveTo(pinCenter.dx, pinCenter.dy - w * 0.055)
      ..cubicTo(
        pinCenter.dx + w * 0.045,
        pinCenter.dy - w * 0.005,
        pinCenter.dx + w * 0.04,
        pinCenter.dy + w * 0.04,
        pinCenter.dx,
        pinCenter.dy + w * 0.04,
      )
      ..cubicTo(
        pinCenter.dx - w * 0.04,
        pinCenter.dy + w * 0.04,
        pinCenter.dx - w * 0.045,
        pinCenter.dy - w * 0.005,
        pinCenter.dx,
        pinCenter.dy - w * 0.055,
      )
      ..close();
    canvas.drawPath(pinPath, Paint()..color = style.accentColor.withValues(alpha: 0.85));

    // Neck
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.43, h * 0.54, w * 0.14, h * 0.16),
        Radius.circular(w * 0.05),
      ),
      Paint()..color = style.skinColor,
    );

    // Back hair for variants 1 and 3
    if (variant == 1 || variant == 3) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.27, h * 0.23, w * 0.46, h * 0.36),
          Radius.circular(w * 0.18),
        ),
        Paint()..color = style.hairColor,
      );
    }

    // Head
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.50, h * 0.42),
        width: w * 0.36,
        height: h * 0.40,
      ),
      Paint()..color = style.skinColor,
    );

    // Top hair silhouette
    final hairPath = Path()
      ..moveTo(w * 0.31, h * 0.38)
      ..quadraticBezierTo(w * 0.32, h * 0.18, w * 0.50, h * 0.19)
      ..quadraticBezierTo(w * 0.68, h * 0.18, w * 0.69, h * 0.38)
      ..quadraticBezierTo(w * 0.61, h * 0.29, w * 0.50, h * (variant.isEven ? 0.30 : 0.27))
      ..quadraticBezierTo(w * 0.39, h * 0.29, w * 0.31, h * 0.38)
      ..close();
    canvas.drawPath(hairPath, Paint()..color = style.hairColor);

    // Eyes
    final eyePaint = Paint()..color = const Color(0xFF1F2426);
    canvas.drawCircle(Offset(w * 0.43, h * 0.43), w * 0.022, eyePaint);
    canvas.drawCircle(Offset(w * 0.57, h * 0.43), w * 0.022, eyePaint);

    // Friendly smile
    final smilePaint = Paint()
      ..color = const Color(0xFF6B3B2B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.022
      ..strokeCap = StrokeCap.round;
    final smilePath = Path()
      ..moveTo(w * 0.43, h * 0.50)
      ..quadraticBezierTo(w * 0.50, h * 0.56, w * 0.57, h * 0.50);
    canvas.drawPath(smilePath, smilePaint);
  }

  @override
  bool shouldRepaint(covariant _PortraitPainter oldDelegate) {
    return oldDelegate.style != style || oldDelegate.variant != variant;
  }
}
