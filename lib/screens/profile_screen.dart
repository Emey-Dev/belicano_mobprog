import 'package:belicano_mobprog/widgets/custom_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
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
  // Photos section method with GestureDetector and customShowImageDialog
  Widget photosSection() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        // Photo 1 - Marigold
        GestureDetector(
          child: CachedNetworkImage(
            imageUrl:
                'https://www.gardendesign.com/pictures/images/900x705Max/dream-team-s-portland-garden_6/marigold-flowers-orange-pixabay_12708.jpg',
            imageBuilder: (context, imageProvider) => Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: imageProvider,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            placeholder: (context, url) => Container(
              color: Colors.grey[300],
              child: const Center(child: CircularProgressIndicator()),
            ),
            errorWidget: (context, url, error) => Container(
              color: Colors.grey[400],
              child: const Icon(Icons.error),
            ),
          ),
          onTap: () => customShowImageDialog(
            context,
            imageUrl:
                'https://www.gardendesign.com/pictures/images/900x705Max/dream-team-s-portland-garden_6/marigold-flowers-orange-pixabay_12708.jpg',
          ),
        ),
        // Photo 2 - Lilac
        GestureDetector(
          onTap: () => customShowImageDialog(
            context,
            imageUrl:
                'https://www.marthastewart.com/thmb/zTplmv6Sr6psEoasMP3ol4DK9zY=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/GettyImages-168280484-c3f287fde2a543f5a22587bf3429bb9b.jpg',
          ),
          child: Container(
            padding: const EdgeInsets.all(8),
            color: Colors.teal[100],
            child: CachedNetworkImage(
              imageUrl:
                  'https://www.marthastewart.com/thmb/zTplmv6Sr6psEoasMP3ol4DK9zY=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/GettyImages-168280484-c3f287fde2a543f5a22587bf3429bb9b.jpg',
              fit: BoxFit.cover,
              placeholder: (context, url) => const Center(
                child: CircularProgressIndicator(),
              ),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
          ),
        ),
        // Photo 3 - Local asset (coco.jpg)
        GestureDetector(
          onTap: () => customShowImageDialog(
            context,
            imageUrl: 'assets/images/coco.jpg',
            isNetworkImage: false,
          ),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Colors.teal,
              image: DecorationImage(
                image: AssetImage('assets/images/coco.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        // Photo 4 - Local asset (mark.jpg)
        GestureDetector(
          onTap: () => customShowImageDialog(
            context,
            imageUrl: 'assets/images/mark.jpg',
            isNetworkImage: false,
          ),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Colors.teal,
              image: DecorationImage(
                image: AssetImage('assets/images/mark.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ],
    );
  }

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
              //ENHANCEMENT 3 - LABACT#6*****
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Cover Photo
                  CachedNetworkImage(
                    imageUrl:
                        'https://scontent.fmnl17-1.fna.fbcdn.net/v/t39.30808-1/471734696_122220412634033233_1552608842283005632_n.jpg?stp=dst-jpg_s200x200_tt6&_nc_cat=101&ccb=1-7&_nc_sid=e99d92&_nc_eui2=AeF8X8Os1xB0LcbppnXI6conLGPaTOk0yXUsY9pM6TTJde3o3LY7DN787M9lbkM2UNEQK7PINvWRcxvx-TF5Hsvu&_nc_ohc=iLINK36lTRAQ7kNvwHjFgiM&_nc_oc=AdkbjIANL4Fk__9ElOBg-ASgYO3Bm8kGPnN-9IqHsu4dB2kxs5h1nU-Shx7hynVgPDE&_nc_zt=24&_nc_ht=scontent.fmnl17-1.fna&_nc_gid=rXK9vjS_En9h-nByrlkVlw&oh=00_AfpZbXIdaZu37rf7_ae5n6DLokDbi9j2u3rkkg3jfb-EEg&oe=697B9F36',
                    imageBuilder: (context, imageProvider) => Container(
                      height: 200,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    placeholder: (context, url) => Container(
                      height: 200,
                      color: Colors.grey[300],
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                    errorWidget: (context, url, error) => Container(
                      height: 200,
                      color: Colors.grey[400],
                      child: const Icon(Icons.error),
                    ),
                  ),
                  // Profile Picture
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.white,
                          child: CachedNetworkImage(
                            imageUrl:
                                'https://scontent.fmnl17-1.fna.fbcdn.net/v/t39.30808-6/471734696_122220412634033233_1552608842283005632_n.jpg?_nc_cat=101&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeF8X8Os1xB0LcbppnXI6conLGPaTOk0yXUsY9pM6TTJde3o3LY7DN787M9lbkM2UNEQK7PINvWRcxvx-TF5Hsvu&_nc_ohc=jqed_-fA8UEQ7kNvwF3JDh1&_nc_oc=AdkBynTdUcs_SjfpmNtLmZmHM0uJLLPNYGTAaOvSjKFCKEJbbBe_R1H-GgVrLiK2low&_nc_zt=23&_nc_ht=scontent.fmnl17-1.fna&_nc_gid=zlfon2FBGsgceRzjoEZb3w&oh=00_AfvAw_8gf3UQe6nY3QxA_7pjXjuwfFSUL8MO8Pigpk2sUQ&oe=69854291',
                            imageBuilder: (context, imageProvider) =>
                                CircleAvatar(
                              radius: 48,
                              backgroundImage: imageProvider,
                            ),
                            placeholder: (context, url) =>
                                const CircularProgressIndicator(),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error),
                          ),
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
              // Profile Info Section
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFont(
                      text: widget.username,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomFont(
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
              // Tab Bar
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
              // Tab Bar View
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(
                  children: [
                    // Posts Tab
                    Column(
                      children: [
                        PostCard(
                          userName: 'Mark Antonio Belicano',
                          postContent:
                              'Finished my Flutter Laboratory Activity 3!',
                          numOfLikes: 777,
                          date: 'December 14, 2025',
                          profileImageUrl:
                              'https://scontent.fmnl17-1.fna.fbcdn.net/v/t39.30808-6/471734696_122220412634033233_1552608842283005632_n.jpg?_nc_cat=101&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeF8X8Os1xB0LcbppnXI6conLGPaTOk0yXUsY9pM6TTJde3o3LY7DN787M9lbkM2UNEQK7PINvWRcxvx-TF5Hsvu&_nc_ohc=jqed_-fA8UEQ7kNvwF3JDh1&_nc_oc=AdkBynTdUcs_SjfpmNtLmZmHM0uJLLPNYGTAaOvSjKFCKEJbbBe_R1H-GgVrLiK2low&_nc_zt=23&_nc_ht=scontent.fmnl17-1.fna&_nc_gid=zlfon2FBGsgceRzjoEZb3w&oh=00_AfvAw_8gf3UQe6nY3QxA_7pjXjuwfFSUL8MO8Pigpk2sUQ&oe=69854291',
                        ),
                        PostCard(
                          userName: 'Mark Antonio Belicano',
                          postContent: 'Marigold',
                          numOfLikes: 9999,
                          hasImage: true,
                          date: 'December 15, 2025',
                          profileImageUrl:
                              'https://scontent.fmnl17-1.fna.fbcdn.net/v/t39.30808-6/471734696_122220412634033233_1552608842283005632_n.jpg?_nc_cat=101&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeF8X8Os1xB0LcbppnXI6conLGPaTOk0yXUsY9pM6TTJde3o3LY7DN787M9lbkM2UNEQK7PINvWRcxvx-TF5Hsvu&_nc_ohc=jqed_-fA8UEQ7kNvwF3JDh1&_nc_oc=AdkBynTdUcs_SjfpmNtLmZmHM0uJLLPNYGTAaOvSjKFCKEJbbBe_R1H-GgVrLiK2low&_nc_zt=23&_nc_ht=scontent.fmnl17-1.fna&_nc_gid=zlfon2FBGsgceRzjoEZb3w&oh=00_AfvAw_8gf3UQe6nY3QxA_7pjXjuwfFSUL8MO8Pigpk2sUQ&oe=69854291',
                          feedImg:
                              'https://www.gardendesign.com/pictures/images/675x529Max/site_3/marigold-flowers-orange-pixabay_12708.jpg',
                        ),
                        PostCard(
                          userName: 'Mark Antonio Belicano',
                          postContent: 'Dave Mann',
                          numOfLikes: 968,
                          date: 'December 15, 2025',
                          profileImageUrl:
                              'https://scontent.fmnl17-1.fna.fbcdn.net/v/t39.30808-6/471734696_122220412634033233_1552608842283005632_n.jpg?_nc_cat=101&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeF8X8Os1xB0LcbppnXI6conLGPaTOk0yXUsY9pM6TTJde3o3LY7DN787M9lbkM2UNEQK7PINvWRcxvx-TF5Hsvu&_nc_ohc=jqed_-fA8UEQ7kNvwF3JDh1&_nc_oc=AdkBynTdUcs_SjfpmNtLmZmHM0uJLLPNYGTAaOvSjKFCKEJbbBe_R1H-GgVrLiK2low&_nc_zt=23&_nc_ht=scontent.fmnl17-1.fna&_nc_gid=zlfon2FBGsgceRzjoEZb3w&oh=00_AfvAw_8gf3UQe6nY3QxA_7pjXjuwfFSUL8MO8Pigpk2sUQ&oe=69854291',
                        ),
                      ],
                    ),
                    // About Tab
                    const Column(
                      children: [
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
                    // Photos Tab - Using the photosSection method
                    photosSection(),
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