
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() =>
      _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> notifications = [
    {
      'name': 'Michael Jackstone',
      'profileImage': 'assets/images/profiles/michaeljackstone.jpg',
      'post': 'Post',
      'description': 'Description',
    },
    {
      'name': 'Esmer Inggoy',
      'profileImage': 'assets/images/profiles/esmeringgoy.jpg',
      'post': 'Photo',
      'description': 'Shared a new photo.',
    },
    {
      'name': 'Dinorobong Thorbo',
      'profileImage': 'assets/images/profiles/dinorobongthorbo.jpg',
      'post': 'Post',
      'description': 'Liked your recent post.',
    },
    {
      'name': 'Joshua Garcia',
      'profileImage': 'assets/images/profiles/joshuagarcia.jpg',
      'post': 'Post',
      'description': 'Commented on your post.',
    },
    {
      'name': 'Jason Ty',
      'profileImage': 'assets/images/profiles/jasonty.jpg',
      'post': 'Photo',
      'description': 'Tagged you in a photo.',
    },
    {
      'name': 'Chuu',
      'profileImage': 'assets/images/profiles/chuu.jpg',
      'post': 'Post',
      'description': 'Shared a new update.',
    },
    {
      'name': 'Kerwin Noha',
      'profileImage': 'assets/images/profiles/kerwinnoha.jpg',
      'post': 'Post',
      'description': 'Liked your photo.',
    },
    {
      'name': 'Yah Torbo',
      'profileImage': 'assets/images/profiles/yahtorbo.jpg',
      'post': 'Photo',
      'description': 'Mentioned you in a post.',
    },
    {
      'name': 'Pham Hanni',
      'profileImage': 'assets/images/profiles/phamhanni.jpg',
      'post': 'Post',
      'description': 'Commented: Nice picture!',
    },
    {
      'name': 'Bea Baduday',
      'profileImage': 'assets/images/profiles/beabaduday.jpg',
      'post': 'Post',
      'description': 'Liked your recent update.',
    },
    {
      'name': 'Michael Jackstone',
      'profileImage': 'assets/images/profiles/michaeljackstone.jpg',
      'post': 'Photo',
      'description': 'Shared a new photo.',
    },
    {
      'name': 'Esmer Inggoy',
      'profileImage': 'assets/images/profiles/esmeringgoy.jpg',
      'post': 'Post',
      'description': 'Tagged you in a post.',
    },
    {
      'name': 'Dinorobong Thorbo',
      'profileImage': 'assets/images/profiles/dinorobongthorbo.jpg',
      'post': 'Post',
      'description': 'Reacted to your post.',
    },
    {
      'name': 'Joshua Garcia',
      'profileImage': 'assets/images/profiles/joshuagarcia.jpg',
      'post': 'Photo',
      'description': 'Commented on your photo.',
    },
    {
      'name': 'Jason Ty',
      'profileImage': 'assets/images/profiles/jasonty.jpg',
      'post': 'Post',
      'description': 'Shared a new update.',
    },
    {
      'name': 'Chuu',
      'profileImage': 'assets/images/profiles/chuu.jpg',
      'post': 'Post',
      'description': 'Liked your comment.',
    },
    {
      'name': 'Kerwin Noha',
      'profileImage': 'assets/images/profiles/kerwinnoha.jpg',
      'post': 'Photo',
      'description': 'Tagged you in a photo.',
    },
    {
      'name': 'Yah Torbo',
      'profileImage': 'assets/images/profiles/yahtorbo.jpg',
      'post': 'Post',
      'description': 'Commented on your update.',
    },
    {
      'name': 'Pham Hanni',
      'profileImage': 'assets/images/profiles/phamhanni.jpg',
      'post': 'Post',
      'description': 'Reacted to your photo.',
    },
    {
      'name': 'Bea Baduday',
      'profileImage': 'assets/images/profiles/beabaduday.jpg',
      'post': 'Photo',
      'description': 'Shared a new picture.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) =>
            const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = notifications[index];

          return notif.Notification(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            profileImage: item['profileImage']!,
          );
        },
      ),
    );
  }
}
