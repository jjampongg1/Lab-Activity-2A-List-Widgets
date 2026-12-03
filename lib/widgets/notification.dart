
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.profileImage,
  });

  final String name;
  final String post;
  final String description;
  final String profileImage;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.w),
      color: Colors.white,
      child: Row(
        children: [
          CircleAvatar(
            radius: 20.r,
            backgroundImage: AssetImage(profileImage),
          ),
          SizedBox(width: 10.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 14.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: 11.sp,
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: 10.sp,
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),

          const Spacer(),
          const Icon(
            Icons.more_horiz,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
