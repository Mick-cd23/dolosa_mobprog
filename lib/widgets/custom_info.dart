import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dolosa_mobprog/constants.dart';
import 'package:dolosa_mobprog/screens/detail_screen.dart';
import 'package:dolosa_mobprog/widgets/custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.icon = const Icon(Icons.person),
    this.date = '',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
  });

  final String? avatarImage; // asset or network image; empty -> person icon
  final String name;
  final String post;
  final String description;

  final Icon icon; // shown when there is no image
  final String date;
  final int numOfLikes;
  final bool atProfiles; // true = used in profile tabs (no detail screen)
  final String imageUrl;

  // Enhancement 2: notification icon is an image, person icon if no image
  Widget _buildAvatar() {
    final a = avatarImage?.trim() ?? '';
    if (a.isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setSp(22),
        backgroundColor: Colors.grey.shade300,
        child: icon,
      );
    }
    return appAvatar(a, ScreenUtil().setSp(22));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          if (atProfiles) {
            debugPrint('Navigating to profile of $name');
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: name,
                  postContent: post,
                  date: date,
                  numOfLikes: numOfLikes,
                  imageUrl: imageUrl,
                  profileImageUrl: avatarImage ?? '',
                ),
              ),
            );
          }
        },
        child: Row(
          children: [
            _buildAvatar(),
            SizedBox(width: ScreenUtil().setSp(10)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
