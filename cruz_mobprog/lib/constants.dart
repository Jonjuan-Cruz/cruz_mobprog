import 'package:flutter/material.dart';

class AppStrings {
  AppStrings._();

  static const String appName = 'facecard';
}

class AppColors {
  AppColors._();

  
  static const Color facebookBlue = Color(0xFF1877F2);
  static const Color white = Colors.white;
  static const Color black = Color(0xFF050505); 
  static const Color grey = Color(0xFF65676B);
  static const Color lightGrey = Color(0xFFE4E6EB);
  static const Color divider = Color(0xFFCED0D4);
  static const Color background = Color(0xFFF0F2F5); 
  static const Color unreadBlue = Color(0xFFE7F3FF); 
  static const Color red = Color(0xFFF02849); 
}

class AppProfile {
  AppProfile._();

  static const String name = 'Jonjuan Cruz';
  static const String avatar = 'assets/images/avatar_me.jpg';

  static const String cover = 'assets/images/cover_us.png';

  static const String bio = 'Digital creator · Public figure';
  static const int followers = 20000;
  static const int following = 312;
}

String formatCount(int n) {
  String trim(double v) {
    final s = ((v * 10).floor() / 10).toStringAsFixed(1);
    return s.endsWith('.0') ? s.substring(0, s.length - 2) : s;
  }

  if (n >= 1000000) return '${trim(n / 1000000)}M';
  if (n >= 1000) return '${trim(n / 1000)}K';
  return '$n';
}

class AppAvatars {
  AppAvatars._();

  static const Map<String, String> byName = {
    AppProfile.name: AppProfile.avatar,
    'Juan Tamad': 'assets/images/juan_new.jpg',
    'Aling Nena Sari-Sari': 'assets/images/avatar_nena.png',
    'Pedro Penduko Jr.': 'assets/images/pedro_new.png',
    'Ate Gigi Chismosa': 'assets/images/gigi_new.png',
    'Boy Pogi Tricycle': 'assets/images/boy_new.png',
    'Lola Remedios Online': 'assets/images/lola_new.png',
    'Bebang Kape': 'assets/images/bebang_new.png',
    'Dok Hugot': 'assets/images/doc_new.png',
    'Mang Kanor Lugawan': 'assets/images/kanor_new.png',
  };
}
