import 'package:flutter/material.dart';
import '../widgets/composer.dart';
import '../widgets/newsfeed_card.dart';
import '../widgets/stories_row.dart';


class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    required this.shares,
    this.avatarAsset,
    this.imageAsset,
    this.isLiked = false,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final int comments;
  final int shares;
  bool isLiked;
  final String? avatarAsset; 
  final String? imageAsset; 
}

const String _myName = 'Jonjuan Cruz';
const String _me = 'assets/images/avatar_me.jpg';
const String _sunset = 'assets/images/juan_post.jpg';
const String _rain = 'assets/images/gigi_post.png';
const String _food = 'assets/images/food_post.png';

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen>
    with AutomaticKeepAliveClientMixin {
  final List<Post> _posts = [
    Post(authorName: _myName, date: 'Oct 11', text: 'Kamusta! Ako lang ba, o ang bilis ng December? Parang kahapon lang, Ber months pa.', likes: 100, comments: 12, shares: 2, avatarAsset: _me),
    Post(authorName: 'Juan Tamad', date: '2 oras', text: 'Nag-aral ako kagabi. Nakatulog nga lang ako sa page 1. Pero nag-aral ako, ha.', likes: 200, comments: 42, shares: 5, imageAsset: _sunset),
    Post(authorName: 'Aling Nena Sari-Sari', date: 'Kahapon', text: 'Hindi po ako nagpapautang. Pero pwede kayong magsulat sa notebook. Sa langit na po ang singilan.', likes: 58, comments: 7, shares: 1),
    Post(authorName: 'Pedro Penduko Jr.', date: 'Nov 30', text: 'Happy Bonifacio Day! Walang pasok, kaya walang gising din hanggang tanghali.', likes: 134, comments: 20, shares: 4),
    Post(authorName: 'Ate Gigi Chismosa', date: 'Nov 28', text: 'Hindi ako chismosa, informed lang. Ikaw, updated ka na ba?', likes: 245, comments: 31, shares: 9, imageAsset: _rain),
    Post(authorName: 'Boy Pogi Tricycle', date: 'Nov 25', text: 'Sampung piso lang ang pamasahe, pero ang traffic, libre. Sakay na, boss!', likes: 21, comments: 15, shares: 0),
    Post(authorName: 'Lola Remedios Online', date: 'Nov 22', text: 'Apo, paano mag-like? Napindot ko na yung puso, pero hindi pa rin ako masaya.', likes: 189, comments: 58, shares: 13),
    Post(authorName: 'Bebang Kape', date: 'Nov 20', text: 'Hindi ako adik sa kape. Ang kape lang ang laging nandiyan para sa akin. Hindi tulad ng ex ko.', likes: 176, comments: 26, shares: 6),
    Post(authorName: 'Dok Hugot', date: 'Nov 18', text: 'Reminder: Thursday ang deadline ng Lab 2A. Wednesday night pa lang ako nagsisimula, as usual.', likes: 67, comments: 9, shares: 11),
    Post(authorName: 'Mang Kanor Lugawan', date: 'Nov 15', text: 'Ulan na naman. Lugaw weather! Libre ang itlog para sa unang 3 papasok.', likes: 43, comments: 5, shares: 1, imageAsset: _food),
  ];

  @override
  bool get wantKeepAlive => true;

  void _toggleLike(int index) {
    setState(() {
      final post = _posts[index];
      post.isLiked = !post.isLiked;
      post.likes += post.isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return ListView.builder(
      itemCount: _posts.length + 2,
      itemBuilder: (context, index) {
        if (index == 0) {
          return const Composer(myName: _myName, avatarAsset: _me);
        }
        if (index == 1) {
          return const StoriesRow(myName: _myName, avatarAsset: _me);
        }
        final postIndex = index - 2;
        final post = _posts[postIndex];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          comments: post.comments,
          shares: post.shares,
          isLiked: post.isLiked,
          avatarAsset: post.avatarAsset,
          imageAsset: post.imageAsset,
          onLike: () => _toggleLike(postIndex),
        );
      },
    );
  }
}
