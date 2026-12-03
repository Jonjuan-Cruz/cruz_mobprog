import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

// Round profile picture. With an asset it shows the image; without one
// it looks for the name in AppAvatars, and if there is
// still none it shows the person's initials on a color chosen from the name, so
// every friend looks different without needing many image files.

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.name,
    this.assetPath,
    this.radius = 20,
  });

  final String name;
  final String? assetPath;
  final double radius;

  static const List<Color> _palette = <Color>[
    Color(0xFFE91E63),
    Color(0xFF9C27B0),
    Color(0xFF3F51B5),
    Color(0xFF009688),
    Color(0xFFFF9800),
    Color(0xFF795548),
    Color(0xFF43A047),
    Color(0xFFE53935),
  ];

  String get _initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    final first = parts.first.isEmpty ? '?' : parts.first[0];
    final last = parts.length > 1 ? parts.last[0] : '';
    return (first + last).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    // Use the given picture, or the one registered for this name.
    final path = assetPath ?? AppAvatars.byName[name];
    if (path != null) {
      return CircleAvatar(
        radius: radius.r,
        backgroundColor: AppColors.lightGrey,
        backgroundImage: AssetImage(path),
        onBackgroundImageError: (error, stackTrace) {},
      );
    }
    final color = _palette[name.codeUnits.fold<int>(0, (a, b) => a + b) %
        _palette.length];
    return CircleAvatar(
      radius: radius.r,
      backgroundColor: color,
      child: Text(
        _initials,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: (radius * 0.8).sp,
        ),
      ),
    );
  }
}
