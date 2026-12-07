import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/app_logo.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  static const List<Widget> _pages = <Widget>[
    NewsFeedScreen(),
    NotificationScreen(),
    ProfileScreen(),
  ];

  static const List<String> _titles = <String>[
    AppStrings.appName,
    'Notifications',
    'Profile',
  ];

  Widget _title() {
    if (_index == 0) return const AppLogo();
    return Text(
      _titles[_index],
      style: TextStyle(
        color: AppColors.black,
        fontSize: 24.sp,
        fontWeight: FontWeight.w800,
      ),
    );
  }

  BottomNavigationBarItem _item(
      IconData outlined, IconData filled, String label,
      {int badge = 0}) {
    Widget wrap(IconData data) {
      final icon = Icon(data, size: 26.r);
      if (badge == 0) return icon;
      return Badge(
        label: Text('$badge'),
        backgroundColor: AppColors.red,
        child: icon,
      );
    }

    return BottomNavigationBarItem(
      icon: wrap(outlined),
      activeIcon: wrap(filled),
      label: label,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        titleSpacing: 12.w,
        title: _title(),
        actions: [
          _CircleAction(icon: Icons.search),
          SizedBox(width: 8.w),
          _CircleAction(icon: Icons.chat_bubble_outline),
          SizedBox(width: 12.w),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.divider),
        ),
      ),

      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.facebookBlue,
        unselectedItemColor: AppColors.grey,
        selectedFontSize: 12.sp,
        unselectedFontSize: 12.sp,
        items: [
          _item(Icons.home_outlined, Icons.home, 'Home'),
          _item(Icons.notifications_none, Icons.notifications,
              'Notifications',
              badge: 5),
          _item(Icons.person_outline, Icons.person, 'Profile'),
        ],
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  const _CircleAction({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38.r,
      height: 38.r,
      decoration: const BoxDecoration(
        color: AppColors.lightGrey,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppColors.black, size: 22.r),
    );
  }
}
