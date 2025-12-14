import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:belicano_mobprog/constants.dart';
import 'custom_font.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName, postContent, date, profilePic, feedImg;
  final int numOfLikes;
  final bool hasImage;
  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.profilePic = '',
    required this.date,
    this.feedImg = '',
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                setProfile(40), //ENHANCEMENT #1
                SizedBox(width: ScreenUtil().setWidth(10)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFont(
                      text: userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomFont(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(3)),
                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: ScreenUtil().setSp(15),
                        ),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            //Post Content
            CustomFont(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            hasImage == true
                ? setFeedImage() //ENHANCEMENT #3 
                : SizedBox(height: ScreenUtil().setHeight(1)),
            setFeedInteraction(), //ENHANCEMENT #2 
            Row(
              children: [
                setProfile(30), //ENHANCEMENT #1 
                SizedBox(width: ScreenUtil().setWidth(10)),
                Container(
                  padding: EdgeInsets.fromLTRB(ScreenUtil().setSp(10), 0, 0, 0),
                  alignment: Alignment.centerLeft,
                  height: ScreenUtil().setHeight(25),
                  width: ScreenUtil().setWidth(320),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.all(
                      Radius.circular(ScreenUtil().setSp(10)),
                    ),
                  ),
                  child: CustomFont(
                    text: 'Write a comment...',
                    fontSize: ScreenUtil().setSp(11),
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setSp(11)),
            CustomFont(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }

  //ENHANCEMENT #1
  Widget setProfile(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: profilePic.isNotEmpty
            ? DecorationImage(
                image: AssetImage('assets/images/$profilePic'),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: profilePic.isEmpty ? const Icon(Icons.person) : null,
    );
  }

  //ENHANCEMENT #2
  Widget setFeedImage() {
    return Container(
      height: ScreenUtil().setHeight(200),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/$feedImg'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  //ENHANCEMENT #3
  Widget setFeedInteraction() {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey, width: 0.5)),
      ),
      margin: EdgeInsets.only(bottom: ScreenUtil().setSp(10)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton.icon(
            onPressed: () {
              print('Liked');
            },
            icon: const Icon(Icons.thumb_up, color: FB_DARK_PRIMARY),
            label: CustomFont(
              text: numOfLikes.toString(),
              fontSize: ScreenUtil().setSp(12),
              color: FB_DARK_PRIMARY,
            ),
          ),
          TextButton.icon(
            onPressed: () {
              print('Comment');
            },
            icon: const Icon(Icons.comment, color: FB_DARK_PRIMARY),
            label: CustomFont(
              text: 'Comment',
              fontSize: ScreenUtil().setSp(12),
              color: FB_DARK_PRIMARY,
            ),
          ),
          TextButton.icon(
            onPressed: () {
              print('Share');
            },
            icon: const Icon(Icons.redo, color: FB_DARK_PRIMARY),
            label: CustomFont(
              text: 'Share',
              fontSize: ScreenUtil().setSp(12),
              color: FB_DARK_PRIMARY,
            ),
          ),
        ],
      ),
    );
  }
}
