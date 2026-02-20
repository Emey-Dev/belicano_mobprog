import 'package:belicano_mobprog/constants.dart';
import '../widgets/custom_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';

class DetailScreen extends StatefulWidget {
  //LAB ACT 4 ENHANCEMENT #3
  final String userName;
  final String postContent;
  final String date;
  final String imageUrl;
  final String profileImageUrl;
  int numOfLikes;

  DetailScreen({super.key})
    : userName = "N/A",
      postContent = "N/A",
      date = "N/A",
      imageUrl = "N/A",
      profileImageUrl = "N/A",
      numOfLikes = 0;

  DetailScreen.init({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.imageUrl = '',
    this.profileImageUrl = '',
    this.numOfLikes = 0,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: FB_LIGHT_BLUE,
        centerTitle: true,
        iconTheme: const IconThemeData(color: FB_TEXT_COLOR_WHITE),
        title: CustomFont(
          text: widget.userName, // Enhancement #3 - LabAct5 *****
          fontSize: ScreenUtil().setSp(20),
          fontWeight: FontWeight.bold,
          color: FB_TEXT_COLOR_WHITE,
        ),
      ),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            children: [
              //ENHANCEMENT 3 - LABACT#6*****
              // NETWORK IMAGE NA SIYA
              (widget.imageUrl == '' || widget.imageUrl == "N/A")
                  ? SizedBox(height: ScreenUtil().setHeight(0))
                  : CachedNetworkImage(
                      imageUrl: widget.imageUrl,
                      height: 300.h,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        height: 300.h,
                        color: Colors.grey[200],
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                      errorWidget: (context, url, error) => Container(
                        height: 300.h,
                        color: Colors.grey[200],
                        child: const Icon(Icons.broken_image, size: 50),
                      ),
                    ),
                    // NETWORK IMAGE NA SIYA

              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    //ENHANCEMENT 3 - LABACT#6*****
                    (widget.profileImageUrl == '' ||
                            widget.profileImageUrl == "N/A")
                        ? const Icon(Icons.person, color: FB_DARK_BLUE)
                        : CircleAvatar(
                            radius: ScreenUtil().setSp(25),
                            backgroundColor: Colors
                                .grey[200], 
                            backgroundImage: NetworkImage(
                              widget.profileImageUrl,
                            ), 
                          ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFont(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(20),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomFont(
                              text: widget.date,
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: FB_PRIMARY,
                              size: ScreenUtil().setSp(18),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Spacer(),
                    Icon(Icons.more_horiz),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                alignment: Alignment.centerLeft,
                child: CustomFont(
                  text: widget.postContent,
                  fontSize: ScreenUtil().setSp(18),
                  color: Colors.black,
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Divider(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          if (isLiked) {
                            widget.numOfLikes--;
                            isLiked = false;
                          } else {
                            widget.numOfLikes++;
                            isLiked = true;
                          }
                        });
                        print('Liked: ${widget.numOfLikes}');
                      },
                      icon: Icon(
                        isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                        color: FB_DARK_PRIMARY,
                      ),
                      label: CustomFont(
                        text: (widget.numOfLikes == 0)
                            ? 'Like'
                            : widget.numOfLikes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: FB_DARK_PRIMARY,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.comment, color: FB_DARK_PRIMARY),
                      label: CustomFont(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: FB_DARK_PRIMARY,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.redo, color: FB_DARK_PRIMARY),
                      label: CustomFont(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: FB_DARK_PRIMARY,
                      ),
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
