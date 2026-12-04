import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';
import 'profile_avatar.dart';

// The "What's on your mind?" box at the top of the feed, plus the
// Live / Photo / Reel row under it.

class Composer extends StatelessWidget {
  const Composer({super.key, required this.myName, this.avatarAsset});

  final String myName;
  final String? avatarAsset;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 0),
      child: Column(
        children: [
          Row(
            children: [
              ProfileAvatar(name: myName, assetPath: avatarAsset),
              SizedBox(width: 10.w),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.divider),
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: const CustomText(
                    text: "Ano'ng iniisip mo?",
                    color: AppColors.grey,
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Icon(
                Icons.photo_library,
                color: const Color(0xFF45BD62),
                size: 26.r,
              ),
            ],
          ),
          SizedBox(height: 8.h),
          const Divider(height: 1, color: AppColors.divider),
          Row(
            children: const [
              Expanded(
                child: _ComposerAction(
                  icon: Icons.videocam,
                  color: Color(0xFFF3425F),
                  label: 'Live',
                ),
              ),
              Expanded(
                child: _ComposerAction(
                  icon: Icons.photo_library,
                  color: Color(0xFF45BD62),
                  label: 'Photo',
                ),
              ),
              Expanded(
                child: _ComposerAction(
                  icon: Icons.movie_creation,
                  color: Color(0xFFA033FF),
                  label: 'Reel',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ComposerAction extends StatelessWidget {
  const _ComposerAction({
    required this.icon,
    required this.color,
    required this.label,
  });

  final IconData icon;
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 22.r),
            SizedBox(width: 6.w),
            CustomText(
              text: label,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
