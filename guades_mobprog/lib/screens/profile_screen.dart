import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => ProfileScreenState();
}

class ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 200,
              child: Stack(
                children: [
                  Positioned(
                    left: ScreenUtil().setWidth(0),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.camera_alt,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      right: ScreenUtil().setHeight(55),
                      left: ScreenUtil().setWidth(10),
                    ),
                    child: Column(
                      children: [
                        CustomText(
                          text: 'Cyrus Rj Robles',
                          color: Colors.black,
                          fontSize: ScreenUtil().setSp(15),
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: '1M',
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            SizedBox(
                              width: ScreenUtil().setWidth(5),
                            ),
                            CustomText(
                              text: 'followers',
                              fontSize: ScreenUtil().setSp(12),
                              color: Colors.grey,
                              fontWeight: FontWeight.w400,
                            ),
                            SizedBox(
                              width: ScreenUtil().setWidth(5),
                            ),
                            CustomText(
                              text: '•',
                              fontSize: ScreenUtil().setSp(5),
                              color: Colors.grey,
                            ),
                            SizedBox(
                              width: ScreenUtil().setWidth(5),
                            ),
                            CustomText(
                              text: '1',
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            SizedBox(
                              width: ScreenUtil().setWidth(10),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            CustomButton(buttonType: 'outlined',
  outlineColor: Colors.blue,
  buttonName: 'Follow',
  fontColor: Colors.black,
  onPressed: () {},
),
  
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const TabBar(
              labelColor: Colors.blue,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(text: 'Posts'),
                Tab(text: 'About'),
                Tab(text: 'Photos'),
              ],
            ),

            Expanded(
              child: TabBarView(
                children: [
                  _posts(),
                  about(),
                  _photos(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _posts() {
    return ListView(
      children: [
        PostCard(
          userName: 'Cyrus Rj Robles',
          postContent: 'Kamusta',
          numOfLikes: 100,
          date: 'October 11',
        ),
        PostCard(
          userName: 'Cyrus Rj Robles',
          postContent:
              'Exploring Flutter network images and custom widgets!',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
        ),
        PostCard(
          userName: 'Cyrus Rj Robles',
          postContent: 'Testing local asset image in PostCard.',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
        ),
      ],
    );
  }

  Widget about() {
  return ListView(
    children: [
      CustomInformation(
        name: 'Works',
        post: 'Krusty Crab',
        description: 'Description',
        imageUrl: 'assets/images/download (2).jpg',
      ),
      CustomInformation(
        name: 'Graduated',
        post: 'National University',
        description: 'BSIT MWA',
        imageUrl: 'assets/images/images (1).jpg',
      ),
      CustomInformation(
        name: 'In a relationship',
        post: 'Manila',
        description: 'since 2001',
        icon: Icon(
          Icons.favorite,
          size: ScreenUtil().setSp(35),
        ),
      ),
    ],
  );
}

  
Widget _photos() {
  return GridView.count(
    padding: const EdgeInsets.all(20),
    crossAxisSpacing: 10,
    mainAxisSpacing: 10,
    crossAxisCount: 2,
    children: [
      Image.asset(
        'assets/images/download (2).jpg',
        fit: BoxFit.cover,
      ),
      Image.asset(
        'assets/images/images (1).jpg',
        fit: BoxFit.cover,
      ),
      Container(
        decoration: const BoxDecoration(
          color: Colors.teal,
          image: DecorationImage(
            image: AssetImage('assets/images/download (2).jpg'),
            fit: BoxFit.cover,
          ),
        ),
      ),
      Image.asset(
        'assets/images/images (1).jpg',
        fit: BoxFit.cover,
      ),
    ],
  );
}
  
}
