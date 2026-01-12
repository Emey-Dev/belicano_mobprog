import 'package:flutter/material.dart';
import '../widgets/post_card.dart';


class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      // GENERAL ENHEANCEMENT******
      // ENHANCEMENT #1***** lab 2
      children: const [
        NewsFeedCard(
          userName: 'Mark Antonio Belicano',
          postContent:
              'Just Finished my Flutter Laboratory Activity 1!\n'
              'Just Finished my Flutter Laboratory Activity 2! - December 8, 2025',
          numOfLikes: 100,
          date: 'December 7, 2025',
          profilePic: 'mark.jpg',
        ),
        NewsFeedCard(
          userName: 'Emey Belicano',
          postContent: 'Say HI to my little friend!',
          numOfLikes: 200,
          hasImage: true,
          date: 'December 7, 2025',
          profilePic: 'emey.jpg',
          feedImg: 'littleFriend.jpg',
        ),
        NewsFeedCard(
          userName: 'Dave',
          postContent: 'Dave is Chilling!',
          numOfLikes: 1558,
          hasImage: true,
          date: 'December 8, 2025',
          profilePic: 'dave.jpg',
          feedImg: 'dave-chilling.jpg',
        ),
        NewsFeedCard(
          userName: 'Bancho',
          postContent: 'Sushi Time',
          numOfLikes: 5786,
          hasImage: true,
          date: 'December 8, 2025',
          profilePic: 'bancho.jpg',
          feedImg: 'bancho-aura.webp',
        ),
        NewsFeedCard(
          userName: 'Cobra',
          postContent: 'Time to earn more gold!',
          numOfLikes: 134,
          date: 'December 8, 2025',
          profilePic: 'cobra.webp',
        ),
      ],
    );
  }
}
