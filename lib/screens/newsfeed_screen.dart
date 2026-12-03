
import 'package:flutter/material.dart';

import '../widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  final List<Map<String, dynamic>> posts = const [
    {
      'name': 'Michael Jackstone',
      'content': 'Acolamba walang spotify wrapped? HEEE HEEE!',
      'likes': 800,
      'date': 'December 3',
      'profileImage': 'assets/images/profiles/michaeljackstone.jpg',
      'postImage': null,
    },
    {
      'name': 'Esmer Inggoy',
      'content': 'gud morning mga besh,, Blessed morning... kape w/ Bobet my Idol',
      'likes': 69,
      'date': 'October 12',
      'profileImage': 'assets/images/profiles/esmeringgoy.jpg',
      'postImage': 'assets/images/posts/esmeringgoy_post.jpg',
    },
    {
      'name': 'Dinorobong Thorbo',
      'content': 'Cnabi ko tlga yan mga perds',
      'likes': 600,
      'date': 'October 13',
      'profileImage': 'assets/images/profiles/dinorobongthorbo.jpg',
      'postImage': 'assets/images/posts/dinorobongthorbo_post.jpg',
    },
    {
      'name': 'Joshua Garcia',
      'content': 'No to fuvk silica mga pogi',
      'likes': 67,
      'date': 'October 14',
      'profileImage': 'assets/images/profiles/joshuagarcia.jpg',
      'postImage': null,
    },
    {
      'name': 'Jason Ty',
      'content': 'Me and who????',
      'likes': 500,
      'date': 'October 15',
      'profileImage': 'assets/images/profiles/jasonty.jpg',
      'postImage': 'assets/images/posts/jasonty_post.jpg',
    },
    {
      'name': 'Chuu',
      'content': 'acolamba miss na new jeans? :(',
      'likes': 200,
      'date': 'October 16',
      'profileImage': 'assets/images/profiles/chuu.jpg',
      'postImage': null,
    },
    {
      'name': 'Kerwin Noha',
      'content': 'GTA VI: BAI CITY GAMEPLAY',
      'likes': 666,
      'date': 'October 17',
      'profileImage': 'assets/images/profiles/kerwinnoha.jpg',
      'postImage': 'assets/images/posts/kerwinnoha_post.jpg',
    },
    {
      'name': 'Yah Torbo',
      'content': 'ra meet up sa caloocan, paubos lang MMR',
      'likes': 70,
      'date': 'October 18',
      'profileImage': 'assets/images/profiles/yahtorbo.jpg',
      'postImage': null,
    },
    {
      'name': 'Pham Hanni',
      'content': 'with idol travis brrt brrt straight up!',
      'likes': 900,
      'date': 'October 19',
      'profileImage': 'assets/images/profiles/phamhanni.jpg',
      'postImage': 'assets/images/posts/phamhanni_post.jpg',
    },
    {
      'name': 'Bea Baduday',
      'content': 'Stream Pylon now on Spotibai',
      'likes': 90,
      'date': 'October 20',
      'profileImage': 'assets/images/profiles/beabaduday.jpg',
      'postImage': null,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];

        return NewsFeedCard(
          userName: post['name'],
          postContent: post['content'],
          numOfLikes: post['likes'],
          date: post['date'],
          profileImage: post['profileImage'],
          postImage: post['postImage'],
        );
      },
    );
  }
}
