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
            profileImageUrl:
                'https://scontent.fmnl17-1.fna.fbcdn.net/v/t39.30808-1/471734696_122220412634033233_1552608842283005632_n.jpg?stp=dst-jpg_s200x200_tt6&_nc_cat=101&ccb=1-7&_nc_sid=e99d92&_nc_eui2=AeF8X8Os1xB0LcbppnXI6conLGPaTOk0yXUsY9pM6TTJde3o3LY7DN787M9lbkM2UNEQK7PINvWRcxvx-TF5Hsvu&_nc_ohc=iLINK36lTRAQ7kNvwHjFgiM&_nc_oc=AdkbjIANL4Fk__9ElOBg-ASgYO3Bm8kGPnN-9IqHsu4dB2kxs5h1nU-Shx7hynVgPDE&_nc_zt=24&_nc_ht=scontent.fmnl17-1.fna&_nc_gid=rXK9vjS_En9h-nByrlkVlw&oh=00_AfpZbXIdaZu37rf7_ae5n6DLokDbi9j2u3rkkg3jfb-EEg&oe=697B9F36',
            atProfile: false,
            date: 'December 17, 2025',
            imageUrl:
                'https://scontent.fmnl17-1.fna.fbcdn.net/v/t39.30808-6/480363684_122229915320033233_6065047240964260446_n.jpg?_nc_cat=100&ccb=1-7&_nc_sid=cc71e4&_nc_eui2=AeEKGhXPGGLbA3fBpVkUHR3lV4ek_Oxyn_FXh6T87HKf8fX1RZizXW5qCSR5pncLb3PvbNAvWXUTNFib3vaet91H&_nc_ohc=D4S-1nGQfv0Q7kNvwHhLdyx&_nc_oc=AdloRKenVkhzfJQUiQ6xiEPuxyaRb1uXMG6-AhSpaFyZFdBp-a6F8DalYgevPo7xKOA&_nc_zt=23&_nc_ht=scontent.fmnl17-1.fna&_nc_gid=BBW7uLFWyxhwajd2dNfWUw&oh=00_AfrNtvu9CBNi1-MrVFJX5J0O13ZkRGi_ljGC6dPJmen93A&oe=697BA598',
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
            imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQXQmJ5v1w9S-Skkmo7Lg_fHDcAQ3Ce-HbCXA&s',
            numOfLikes: 5,
          ),
          Divider(),
          notif.CustomInformation(
            name: 'Dave',
            post: 'Dave the Diver',
            description: 'Been Chilling!',
            icon: const Icon(Icons.party_mode),
            profileImageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSNtN5v3VkTIwmFdLfDP3__S0NEu-1x4ynh4A&s',
            atProfile: false,
            date: 'December 17, 2025',
            imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZ6v8fuGaiy35lXVkeAGrtS3IuZNYhUwm3jw&s',
            numOfLikes: 5,
          ),
          Divider(),
          notif.CustomInformation(
            name: 'Bancho',
            post: 'Sushi is Life',
            description: 'Wasabiiii!',
            icon: const Icon(Icons.party_mode),
            profileImageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWq8gYyPsqDDRzulIBc26IEKanPvwA016thg&s',
            atProfile: false,
            date: 'December 17, 2025',
            imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrbpIIOazvax0UHE5crNVxWtk53aPJfIKZsA&s',
            numOfLikes: 5,
          ),
          Divider(),
          notif.CustomInformation(
            name: 'Cobra',
            post: 'Gold is Life',
            description: 'Merry New Year!',
            icon: const Icon(Icons.party_mode),
            profileImageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTW8hgrkbUPCs9p2WZXhs-c5OvktcEdNUkDtg&s',
            atProfile: false,
            date: 'December 17, 2025',
            imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRqZkkMv6zzNHfe42ytumXOx4P-VAHDdcqORg&s',
            numOfLikes: 5,
          ),
          Divider(),
          notif.CustomInformation(
            name: 'Sammy',
            post: 'Music Time',
            description: 'Check this Out!',
            icon: const Icon(Icons.party_mode),
            profileImageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQGyZTfgrUw8HWgR9Uw0vqCL1PLrs2__njP0Q&s',
            atProfile: false,
            date: 'December 17, 2025',
            imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR6Z565oU_zQQArS3lIwj2coD-JeuI5e8OJQg&s',
            numOfLikes: 5,
          ),
          Divider(),
        ],
      ),
    );
  }
}
