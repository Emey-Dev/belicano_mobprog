import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_font.dart';
import '../widgets/custom_button.dart';
import '../constants.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  // Enhancement #3 - LabAct5 *****
  final String username;
  const ProfileScreen({super.key, required this.username}); 

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
                      image: const DecorationImage(
                        image: AssetImage('assets/images/coco.jpg'),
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
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage('assets/images/mark.jpg'),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[100],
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
                    CustomFont(
                      // ENHANCEMENT #1***** lab 3
                      text: widget.username, // Enhancement #3 - LabAct5 *****
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomFont(
                          // ENHANCEMENT #2***** lab 3
                          text: '10M',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomFont(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(
                          width: ScreenUtil().setWidth(5),
                          child: Icon(
                            Icons.circle,
                            size: ScreenUtil().setSp(5),
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomFont(
                          // ENHANCEMENT #2***** lab 3
                          text: '43',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomFont(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: FB_DARK_PRIMARY,
                tabs: [
                  Tab(
                    child: CustomFont(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomFont(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomFont(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              //Enhancement #3***** lab 3
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(
                  children: [
                    Column(
                      children: const [
                        NewsFeedCard(
                          userName: 'Mark Antonio Belicano',
                          postContent:
                              'Finished my Flutter Laboratory Activity 3!',
                          numOfLikes: 777,
                          date: 'December 14, 2025',
                          profilePic: 'mark.jpg',
                        ),
                        NewsFeedCard(
                          userName: 'Mark Antonio Belicano',
                          postContent: 'Grumpy Coco',
                          numOfLikes: 9999,
                          hasImage: true,
                          date: 'December 15, 2025',
                          profilePic: 'mark.jpg',
                          feedImg: 'coco-grumpy.jpg',
                        ),
                        NewsFeedCard(
                          userName: 'Mark Antonio Belicano',
                          postContent: 'Dave Mann',
                          numOfLikes: 968,
                          date: 'December 15, 2025',
                          profilePic: 'mark.jpg',
                        ),
                      ],
                    ),
                    //enhancement #4***** lab 3
                    Column(
                      children: const [
                        ListTile(
                          leading: Icon(Icons.school, color: FB_PRIMARY),
                          title: Text('School'),
                          subtitle: Text('National University - Manila'),
                        ),
                        Divider(),
                        ListTile(
                          leading: Icon(Icons.home, color: FB_PRIMARY),
                          title: Text('Lives in'),
                          subtitle: Text('Caloocan City, Philippines'),
                        ),
                        Divider(),
                        ListTile(
                          leading: Icon(Icons.location_on, color: FB_PRIMARY),
                          title: Text('From'),
                          subtitle: Text('Santa Rosa, Laguna'),
                        ),
                        Divider(),
                        ListTile(
                          leading: Icon(Icons.email, color: FB_PRIMARY),
                          title: Text('Email'),
                          subtitle: Text(
                            'belicanoma@students.national-u.edu.ph',
                          ),
                        ),
                        Divider(),
                        ListTile(
                          leading: Icon(Icons.cake, color: FB_PRIMARY),
                          title: Text('Birthday'),
                          subtitle: Text('October 19, 2003'),
                        ),
                        Divider(),
                      ],
                    ),
                    GridView.count(
                      primary: false,
                      padding: const EdgeInsets.all(20),
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      crossAxisCount: 2,
                      children: <Widget>[
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.teal[100],
                            image: const DecorationImage(
                              image: AssetImage('assets/images/coco.jpg'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.teal[100],
                            image: const DecorationImage(
                              image: AssetImage('assets/images/dave-play.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.teal[100],
                            image: const DecorationImage(
                              image: AssetImage(
                                'assets/images/dave-chilling.jpg',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.teal[100],
                            image: const DecorationImage(
                              image: AssetImage(
                                'assets/images/bancho-aura.webp',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.teal[100],
                            image: const DecorationImage(
                              image: AssetImage('assets/images/cobra.webp'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.teal[100],
                            image: const DecorationImage(
                              image: AssetImage('assets/images/emey.jpg'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
