import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dolosa_mobprog/constants.dart';
import 'package:dolosa_mobprog/widgets/custom_button.dart';
import 'package:dolosa_mobprog/widgets/custom_info.dart';
import 'package:dolosa_mobprog/widgets/custom_text.dart';
import 'package:dolosa_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const String _profilePic = 'assets/images/profile.jpg';
  static const String _coverPic = 'assets/images/cover.jpg';

  // Enhancement 2: followers / following
  static const String _followers = '1.2K';
  static const String _following = '350';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: DecorationImage(
                        image: resolveImage(_coverPic),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundColor: Colors.white,
                          child: appAvatar(_profilePic, ScreenUtil().setWidth(47)),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: profileName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: _followers,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: _following,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: 'Follow',
                          buttonType: 'elevated',
                          onPressed: () {
                            // Handle follow button press
                          },
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          buttonType: 'outlined',
                          onPressed: () {
                            // Handle message button press
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              // The page scrolls as one, so the tab content takes its own height
              // (instead of a fixed SizedBox + TabBarView).
              Builder(
                builder: (context) {
                  final controller = DefaultTabController.of(context);
                  return AnimatedBuilder(
                    animation: controller,
                    builder: (context, _) {
                      return [_posts(), _about(), _photos()][controller.index];
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Enhancement 3: wall posts reuse PostCard (formerly newsfeed_card)
  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: profileName,
          postContent: 'Sunset by the beach is always a good idea. #Travel',
          date: 'Today at 10:30 AM',
          numOfLikes: 1200,
          avatarImage: _profilePic,
          image: _profilePic,
        ),
        PostCard(
          userName: profileName,
          postContent: 'Learning Flutter layout widgets today! #MobileProgramming',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 850,
          avatarImage: _profilePic,
        ),
        PostCard(
          userName: profileName,
          postContent: 'Quiet afternoon in the park.',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 950,
          avatarImage: _profilePic,
          image: _coverPic,
        ),
      ],
    );
  }

  // Enhancement 4: About tab (about me) - reuses CustomInfo
  Widget _about() {
    return Column(
      children: [
        CustomInfo(
          name: 'Works',
          post: 'Student',
          description: 'Mobile Programming, AY 2026-2027',
          avatarImage: _profilePic,
          atProfiles: true,
        ),
        CustomInfo(
          name: 'Education',
          post: 'College Student',
          description: 'Studying mobile app development',
          avatarImage: _profilePic,
          atProfiles: true,
        ),
        CustomInfo(
          name: 'Hobbies',
          post: 'Travelling and Photography',
          description: 'Loves the beach and taking photos',
          avatarImage: _profilePic,
          atProfiles: true,
        ),
      ],
    );
  }

  // Enhancement 5: Photos tab using GridView
  Widget _photos() {
    const photos = <String>[
      'assets/images/profile.jpg',
      'assets/images/cover.jpg',
      'assets/images/post1.jpg',
      'assets/images/post2.jpg',
      'assets/images/post3.jpg',
      'https://picsum.photos/seed/buzzly/400/400', // network image
    ];
    return GridView.count(
      primary: false,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: photos
          .map(
            (p) => ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: appImage(p, fit: BoxFit.cover, cacheWidth: 400),
            ),
          )
          .toList(),
    );
  }
}
