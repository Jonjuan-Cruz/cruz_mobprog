import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';
import 'profile_avatar.dart';

// One post in the newsfeed, laid out like a Facebook post: avatar, name,
// time and audience icon, post text, an optional full-width photo, the
// reaction/comment/share counts, and the Like / Comment / Share buttons.

class NewsFeedCard extends StatelessWidget {
  const NewsFeedCard({
    super.key,
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    required this.shares,
    required this.onLike,
    this.isLiked = false,
    this.avatarAsset,
    this.imageAsset,
  });

  final String authorName;
  final String date;
  final String text;
  final int likes;
  final int comments;
  final int shares;
  final bool isLiked;
  final String? avatarAsset;
  final String? imageAsset;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 8.h),
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar, name, time, and the "..." / "x" icons.
          Padding(
            padding: EdgeInsets.fromLTRB(12.w, 12.h, 8.w, 0),
            child: Row(
              children: [
                ProfileAvatar(name: authorName, assetPath: avatarAsset),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: authorName,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: '$date · ',
                            fontSize: 12,
                            color: AppColors.grey,
                          ),
                          Icon(Icons.public, size: 13.r, color: AppColors.grey),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: AppColors.grey),
                SizedBox(width: 6.w),
                const Icon(Icons.close, color: AppColors.grey),
              ],
            ),
          ),
          // Post text.
          Padding(
            padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 12.h),
            child: Text(
              text,
              style: TextStyle(
                fontSize: (imageAsset == null && text.length < 60 ? 22 : 16).sp,
                color: AppColors.black,
                height: 1.3,
              ),
            ),
          ),
          // Photo: only added when imageAsset is not null.
          if (imageAsset != null) _PostImage(assetPath: imageAsset!),
          // Reactions on the left, comments and shares on the right.
          Padding(
            padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 10.h),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(4.r),
                  decoration: const BoxDecoration(
                    color: AppColors.facebookBlue,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.thumb_up, color: Colors.white, size: 10.r),
                ),
                SizedBox(width: 6.w),
                CustomText(
                  text: '$likes',
                  fontSize: 14,
                  color: AppColors.grey,
                ),
                const Spacer(),
                CustomText(
                  text: '$comments comments · $shares shares',
                  fontSize: 14,
                  color: AppColors.grey,
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: AppColors.divider,
            indent: 12.w,
            endIndent: 12.w,
          ),
          // Like, Comment, and Share are widget-based buttons. Each one
          // takes a third of the row.
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            child: Row(
              children: [
                Expanded(
                  child: _ActionButton(
                    icon: isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    label: 'Like',
                    color: isLiked ? AppColors.facebookBlue : AppColors.grey,
                    onTap: onLike,
                  ),
                ),
                Expanded(
                  child: _ActionButton(
                    icon: Icons.mode_comment_outlined,
                    label: 'Comment',
                    onTap: () {},
                  ),
                ),
                Expanded(
                  child: _ActionButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    onTap: () {},
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// The post photo, built with the Image widget, edge to edge like Facebook.
class _PostImage extends StatelessWidget {
  const _PostImage({required this.assetPath});

  final String assetPath;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 4 / 3,
      child: Image.asset(
        assetPath,
        width: double.infinity,
        fit: BoxFit.cover,
        // If the image file is missing, show a grey placeholder
        // instead of crashing.
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: AppColors.lightGrey,
            alignment: Alignment.center,
            child: const Icon(Icons.image, color: AppColors.grey, size: 48),
          );
        },
      ),
    );
  }
}

// A Like, Comment, or Share button made of widgets
// (InkWell + Row of Icon and CustomText), not a plain IconButton.
class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = AppColors.grey,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6.r),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 20.r),
            SizedBox(width: 6.w),
            CustomText(
              text: label,
              color: color,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
