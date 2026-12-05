import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dolosa_mobprog/widgets/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // 20 notifications: [name, post, description, avatar]
  // avatar can be an asset path, a network URL, or empty (fallback image)
  static const List<List<String>> _data = [
    ['Steve Rogers', 'I can do this all day!', 'Liked your post', 'assets/images/ava4.jpg'],
    ['Tony Stark', 'Weekend hike done!', 'Commented: Great view!', 'assets/images/ava2.jpg'],
    ['Natasha Romanoff', 'Lunch with the team!', 'Shared your post', ''],
    ['Wanda Maximoff', 'Sunday vibes', 'Reacted to your post', 'assets/images/ava5.jpg'],
    ['Bruce Banner', 'Morning city views', 'Liked your post', 'assets/images/ava1.jpg'],
    ['Peter Parker', 'Flying over Manila!', 'Commented: Amazing shot!', 'https://api.dicebear.com/9.x/avataaars/png?seed=Peter'],
    ['Carol Danvers', 'Meet my rainbow pup!', 'Reacted to your post', 'assets/images/ava3.jpg'],
    ['Sam Wilson', 'Weekend hike done!', 'Shared your post', 'assets/images/ava4.jpg'],
    ['Bucky Barnes', 'Lunch with the team!', 'Liked your post', 'assets/images/ava5.jpg'],
    ['Clint Barton', 'Sunday vibes', 'Commented: Looks relaxing!', 'assets/images/ava1.jpg'],
    ['Scott Lang', 'Morning city views', 'Reacted to your post', 'assets/images/ava2.jpg'],
    ['Hope Van Dyne', 'Flying over Manila!', 'Liked your post', 'assets/images/ava3.jpg'],
    ['Stephen Strange', 'I can do this all day!', 'Shared your post', 'assets/images/ava4.jpg'],
    ['Pepper Potts', 'Meet my rainbow pup!', 'Commented: So cute!', 'assets/images/ava5.jpg'],
    ['Nick Fury', 'Weekend hike done!', 'Reacted to your post', 'assets/images/ava1.jpg'],
    ['Maria Hill', 'Lunch with the team!', 'Liked your post', 'assets/images/ava2.jpg'],
    ['Happy Hogan', 'Sunday vibes', 'Commented: Nice one!', 'assets/images/ava3.jpg'],
    ['James Rhodes', 'Morning city views', 'Shared your post', 'assets/images/ava4.jpg'],
    ['Shuri', 'Flying over Manila!', 'Reacted to your post', 'assets/images/ava5.jpg'],
    ['Sam Alexander', 'Meet my rainbow pup!', 'Liked your post', 'assets/images/ava1.jpg'],
  ];

  // images shown on the detail screen (last one is empty -> no image)
  static const List<String> _postImages = [
    'assets/images/post1.jpg',
    'assets/images/post2.jpg',
    'assets/images/post3.jpg',
    'assets/images/post4.jpg',
    'assets/images/mydog.jpg',
    '',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _data.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final n = _data[index];
          return CustomInfo(
            name: n[0],
            post: n[1],
            description: n[2],
            avatarImage: n[3],
            date: 'December ${(index % 5) + 1}, 2026',
            numOfLikes: (index + 1) * 37,
            imageUrl: _postImages[index % _postImages.length],
          );
        },
      ),
    );
  }
}
