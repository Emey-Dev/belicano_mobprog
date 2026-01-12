import '../widgets/custom_info.dart' as notif;
import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => NotificationScreenState();
}

class NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      // GENERAL ENHEANCEMENT****** lab 2
      // ENHANCEMENT #1***** lab 2
      color: Colors.white,
      child: ListView(
        children: [
          notif.CustomInformation(
            name: 'Mark Antonio A. Belicano',
            post: 'Laboratory Activiy 4',
            description: 'Merry New Year!',
            icon: const Icon(Icons.party_mode),
            profileImageUrl: 'mark.jpg',
            atProfile: false,
            date: 'December 17, 2025',
            imageUrl: 'coco-grumpy.jpg',
            numOfLikes: 5,
          ),
          Divider(),
          notif.CustomInformation(
            name: 'Emey Belicano',
            post: 'Beysik',
            description: 'Vacation Mode',
            icon: const Icon(Icons.party_mode),
            profileImageUrl: '',
            atProfile: false,
            date: 'December 17, 2025',
            imageUrl: 'vacation.jpg',
            numOfLikes: 5,
          ),
          Divider(),
          notif.CustomInformation(
            name: 'Dave',
            post: 'Dave the Diver',
            description: 'Been Chilling!',
            icon: const Icon(Icons.party_mode),
            profileImageUrl: 'dave.jpg',
            atProfile: false,
            date: 'December 17, 2025',
            imageUrl: 'dave-chilling.jpg',
            numOfLikes: 5,
          ),
          Divider(),
          notif.CustomInformation(
            name: 'Bancho',
            post: 'Sushi is Life',
            description: 'Wasabiiii!',
            icon: const Icon(Icons.party_mode),
            profileImageUrl: 'bancho.jpg',
            atProfile: false,
            date: 'December 17, 2025',
            imageUrl: 'bancho-aura.webp',
            numOfLikes: 5,
          ),
          Divider(),
          notif.CustomInformation(
            name: 'Cobra',
            post: 'Gold is Life',
            description: 'Merry New Year!',
            icon: const Icon(Icons.party_mode),
            profileImageUrl: 'cobra.webp',
            atProfile: false,
            date: 'December 17, 2025',
            imageUrl: 'cobra-chilling.webp',
            numOfLikes: 5,
          ),
          Divider(),
          notif.CustomInformation(
            name: 'Sammy',
            post: 'Music Time',
            description: 'Check this Out!',
            icon: const Icon(Icons.party_mode),
            profileImageUrl: 'sammy.jpg',
            atProfile: false,
            date: 'December 17, 2025',
            imageUrl: 'sammy-checkout.webp',
            numOfLikes: 5,
          ),
          Divider(),
        
        ],
      ),
    );
  }
}
