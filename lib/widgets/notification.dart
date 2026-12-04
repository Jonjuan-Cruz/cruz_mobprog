import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';
import 'profile_avatar.dart';

// One notification row, like Facebook: the friend's picture with a small
// like / comment / share badge, the name in bold plus what they did, and
// the time. Unread rows have a light blue background and a blue dot.
// Note: Flutter also has a class called Notification, so the screen imports
// this file with a prefix (as notif).

enum NotificationType { like, comment, share }

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.type,
    required this.time,
    this.unread = false,
  });

  final String name;
  final String post;
  final String description;
  final NotificationType type;
  final String time;
  final bool unread;

  IconData get _badgeIcon {
    switch (type) {
      case NotificationType.like:
        return Icons.thumb_up;
      case NotificationType.comment:
        return Icons.mode_comment;
      case NotificationType.share:
        return Icons.share;
    }
  }

  Color get _badgeColor {
    switch (type) {
      case NotificationType.like:
        return AppColors.facebookBlue;
      case NotificationType.comment:
        return const Color(0xFF45BD62);
      case NotificationType.share:
        return const Color(0xFFA033FF);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: unread ? AppColors.unreadBlue : AppColors.white,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      child: Row(
        children: [
          // Avatar with the small badge at the bottom right.
          Stack(
            clipBehavior: Clip.none,
            children: [
              ProfileAvatar(name: name, radius: 28),
              Positioned(
                right: -2.w,
                bottom: -2.h,
                child: Container(
                  padding: EdgeInsets.all(5.r),
                  decoration: BoxDecoration(
                    color: _badgeColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Icon(_badgeIcon, color: Colors.white, size: 11.r),
                ),
              ),
            ],
          ),
          SizedBox(width: 14.w),
          // Expanded keeps long text inside the row (no overflow).
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    style: TextStyle(fontSize: 15.sp, color: AppColors.black),
                    children: [
                      TextSpan(
                        text: name,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(text: ' $description'),
                      // A comment already shows its text, so only likes and
                      // shares add the post title.
                      if (type != NotificationType.comment)
                        TextSpan(
                          text: ' "$post"',
                          style: const TextStyle(color: AppColors.grey),
                        ),
                    ],
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 2.h),
                CustomText(
                  text: time,
                  fontSize: 13,
                  fontWeight: unread ? FontWeight.w600 : FontWeight.normal,
                  color: unread ? AppColors.facebookBlue : AppColors.grey,
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          if (unread)
            Container(
              width: 12.r,
              height: 12.r,
              decoration: const BoxDecoration(
                color: AppColors.facebookBlue,
                shape: BoxShape.circle,
              ),
            )
          else
            const Icon(Icons.more_horiz, color: AppColors.grey),
        ],
      ),
    );
  }
}
