import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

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

  Widget _initialsAvatar() {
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

  @override
  Widget build(BuildContext context) {
    final path = assetPath ?? AppAvatars.byName[name];
    if (path == null || path.trim().isEmpty) return _initialsAvatar();
    return SizedBox.square(
      dimension: radius.r * 2,
      child: ClipOval(
        child: AppImage(
          source: path,
          width: radius.r * 2,
          height: radius.r * 2,
          fallback: _initialsAvatar(),
        ),
      ),
    );
  }
}

class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.source,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallback,
  });

  final String? source;
  final double? width;
  final double? height;
  final BoxFit fit;

  final Widget? fallback;

  Widget _fallback() {
    return fallback ??
        Container(
          width: width,
          height: height,
          color: AppColors.lightGrey,
          alignment: Alignment.center,
          child: const Icon(Icons.image, color: AppColors.grey, size: 48),
        );
  }

  @override
  Widget build(BuildContext context) {
    final src = source?.trim();
    if (src == null || src.isEmpty) return _fallback();

    final isNetwork = src.startsWith('http://') || src.startsWith('https://');
    if (isNetwork) {
      return Image.network(
        src,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return Container(width: width, height: height, color: AppColors.lightGrey);
        },
        errorBuilder: (context, error, stackTrace) => _fallback(),
      );
    }
    return Image.asset(
      src,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => _fallback(),
    );
  }
}
