import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';
import '../widgets/profile_avatar.dart';
import 'newsfeed_screen.dart' show Post;

const String _tell = 'assets/images/tell_post.png';
const String _sides = 'assets/images/sides_post.png';

const List<String> _photos = [
  AppProfile.avatar,
  _tell,
  _sides,
];

class _AboutItem {
  const _AboutItem(this.icon, this.text);

  final IconData icon;
  final String text;
}

const List<_AboutItem> _aboutItems = [
  _AboutItem(Icons.star, AppProfile.bio),
  _AboutItem(Icons.school, 'Studies BSIT, Mobile and Web Applications'),
  _AboutItem(Icons.groups, 'Section INF243'),
  _AboutItem(Icons.coffee, 'Runs on coffee and deadlines'),
  _AboutItem(Icons.location_on, 'Lives in the Philippines'),
  _AboutItem(Icons.rss_feed, 'Followed by 20K people'),
  _AboutItem(Icons.calendar_month, 'Joined facecard in 2026'),
];

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<Post> _posts = [
    Post(
      authorName: AppProfile.name,
      date: 'Dec 7',
      text: 'Thank you sa 20k followers!',
      likes: 24800,
      comments: 1900,
      shares: 640,
      avatarAsset: AppProfile.avatar,
    ),
    Post(
      authorName: AppProfile.name,
      date: 'Dec 3',
      text: 'Simbang gabi o exam week? aray mo',
      likes: 12600,
      comments: 842,
      shares: 305,
      avatarAsset: AppProfile.avatar,
    ),
    Post(
      authorName: AppProfile.name,
      date: 'Nov 29',
      text: 'Diba IT ka? Ayusin mo nga washing machine namin',
      likes: 31200,
      comments: 2400,
      shares: 1100,
      avatarAsset: AppProfile.avatar,
      imageAsset: 'assets/images/tell_post.png',
    ),
    Post(
      authorName: AppProfile.name,
      date: 'Nov 20',
      text: 'i have 2 sides.',
      likes: 9400,
      comments: 611,
      shares: 218,
      avatarAsset: AppProfile.avatar,
      imageAsset: 'assets/images/sides_post.png',
    ),
  ];

  void _toggleLike(int index) {
    setState(() {
      final post = _posts[index];
      post.isLiked = !post.isLiked;
      post.likes += post.isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(child: _buildHeader()),
          SliverPersistentHeader(
            pinned: true,
            delegate: _TabBarDelegate(
              const TabBar(
                labelColor: AppColors.facebookBlue,
                unselectedLabelColor: AppColors.grey,
                indicatorColor: AppColors.facebookBlue,
                labelStyle: TextStyle(fontWeight: FontWeight.w700),
                tabs: [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
              ),
            ),
          ),
        ],
        body: TabBarView(
          children: [
            _buildPostsTab(),
            _buildAboutTab(),
            _buildPhotosTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              SizedBox(
                width: double.infinity,
                height: 170.h,
                child: AppImage(
                  source: AppProfile.cover,
                  width: double.infinity,
                  height: 170.h,
                  fallback: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF1877F2), Color(0xFF6C5CE7)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 12.w,
                bottom: -50.r,
                child: Container(
                  padding: EdgeInsets.all(4.r),
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                  ),
                  child: ProfileAvatar(
                    name: AppProfile.name,
                    assetPath: AppProfile.avatar,
                    radius: 46,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 58.r),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: CustomText(
                        text: AppProfile.name,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    _Count(
                      value: formatCount(AppProfile.followers),
                      label: 'followers',
                    ),
                    CustomText(text: '  ·  ', color: AppColors.grey),
                    _Count(value: formatCount(AppProfile.following), label: 'following'),
                  ],
                ),
                SizedBox(height: 6.h),
                CustomText(
                  text: AppProfile.bio,
                  fontSize: 14,
                  color: AppColors.grey,
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        label: 'Add to story',
                        icon: Icons.add,
                        onPressed: () {},
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: CustomButton(
                        label: 'Edit profile',
                        icon: Icons.edit,
                        filled: false,
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostsTab() {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return PostCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          comments: post.comments,
          shares: post.shares,
          isLiked: post.isLiked,
          avatarAsset: post.avatarAsset,
          imageAsset: post.imageAsset,
          onLike: () => _toggleLike(index),
        );
      },
    );
  }

  Widget _buildAboutTab() {
    return Container(
      color: AppColors.white,
      child: ListView(
        padding: EdgeInsets.all(12.r),
        children: [
          CustomText(
            text: 'About',
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
          SizedBox(height: 8.h),
          CustomText(
            text: "Hi! I'm Jonjuan, a content creator documenting my journey one post at a time. 'I am a simple student with a big dream.' – Rene Baterbonia",
            fontSize: 15,
          ),
          SizedBox(height: 12.h),
          for (final item in _aboutItems)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Row(
                children: [
                  Icon(item.icon, color: AppColors.grey, size: 24.r),
                  SizedBox(width: 14.w),
                  Expanded(child: CustomText(text: item.text, fontSize: 15)),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPhotosTab() {
    return Container(
      color: AppColors.white,
      child: GridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: 4.r,
        crossAxisSpacing: 4.r,
        padding: EdgeInsets.all(4.r),
        children: [
          for (final photo in _photos) AppImage(source: photo, fit: BoxFit.cover),
        ],
      ),
    );
  }
}

class _Count extends StatelessWidget {
  const _Count({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomText(text: value, fontSize: 15, fontWeight: FontWeight.w800),
        CustomText(text: ' $label', fontSize: 15, color: AppColors.grey),
      ],
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  _TabBarDelegate(this.tabBar);

  final TabBar tabBar;

  @override
  double get minExtent => tabBar.preferredSize.height + 1;

  @override
  double get maxExtent => tabBar.preferredSize.height + 1;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: AppColors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          tabBar,
          const Divider(height: 1, thickness: 1, color: AppColors.divider),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(_TabBarDelegate oldDelegate) => false;
}
