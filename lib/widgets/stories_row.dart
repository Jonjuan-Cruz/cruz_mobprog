import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'profile_avatar.dart';

// The horizontal row of story cards under the composer.

class _Story {
  const _Story(this.name, this.top, this.bottom);

  final String name;
  final Color top;
  final Color bottom;
}

const List<_Story> _stories = <_Story>[
  _Story('Juan Tamad', Color(0xFF7F5AF0), Color(0xFF2CB1BC)),
  _Story('Aling Nena', Color(0xFFF76B1C), Color(0xFFFAD961)),
  _Story('Ate Gigi', Color(0xFFEC008C), Color(0xFFFC6767)),
  _Story('Mang Kanor', Color(0xFF11998E), Color(0xFF38EF7D)),
  _Story('Lola Remedios', Color(0xFF396AFC), Color(0xFF2948FF)),
];

class StoriesRow extends StatelessWidget {
  const StoriesRow({super.key, required this.myName, this.avatarAsset});

  final String myName;
  final String? avatarAsset;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 8.h),
      color: AppColors.white,
      padding: EdgeInsets.symmetric(vertical: 12.h),
      height: 200.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        itemCount: _stories.length + 1,
        separatorBuilder: (context, index) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          if (index == 0) {
            return _CreateStoryCard(myName: myName, avatarAsset: avatarAsset);
          }
          return _StoryCard(story: _stories[index - 1]);
        },
      ),
    );
  }
}

class _CreateStoryCard extends StatelessWidget {
  const _CreateStoryCard({required this.myName, this.avatarAsset});

  final String myName;
  final String? avatarAsset;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        width: 105.w,
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.divider),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          children: [
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: avatarAsset != null
                    ? Image.asset(avatarAsset!, fit: BoxFit.cover)
                    : ColoredBox(color: AppColors.lightGrey),
              ),
            ),
            Transform.translate(
              offset: Offset(0, -14.h),
              child: Container(
                padding: EdgeInsets.all(2.r),
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                ),
                child: CircleAvatar(
                  radius: 13.r,
                  backgroundColor: AppColors.facebookBlue,
                  child: Icon(Icons.add, color: Colors.white, size: 18.r),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Transform.translate(
                offset: Offset(0, -8.h),
                child: Text(
                  'Gumawa ng story',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StoryCard extends StatelessWidget {
  const _StoryCard({required this.story});

  final _Story story;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 105.w,
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [story.top, story.bottom],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(2.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.facebookBlue, width: 3),
            ),
            child: ProfileAvatar(name: story.name, radius: 14),
          ),
          const Spacer(),
          Text(
            story.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
