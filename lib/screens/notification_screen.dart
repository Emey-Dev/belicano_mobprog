import '../widgets/notification.dart' as notif;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_font.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => NotificationScreenState();
}

class NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      // GENERAL ENHEANCEMENT******
      // ENHANCEMENT #1*****
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: SingleChildScrollView(
        child: const Column(
          children: [
            notif.Notification(
              name: 'Dave',
              post: 'Tuna Party Invitation',
              description: 'Looking forward to the next event!',
            ),
            Divider(),
            notif.Notification(
              name: 'Bancho',
              post: 'Refill Your Food Supplies',
              description: 'Fetch me some wasabi next time.',
            ),
            Divider(),
            notif.Notification(
              name: 'Cobra',
              post: 'Sushi Branch',
              description: 'Are we earning more gold today?',
            ),
            Divider(),
            notif.Notification(
              name: 'Yoshie',
              post: 'Staff Recruitment',
              description: 'Palnning tto hire more staff soon?',
            ),
            Divider(),
            notif.Notification(
              name: 'Momo',
              post: 'Meow',
              description: 'Meow',
            ),
            Divider(),
            notif.Notification(
              name: 'Ellie',
              post: 'For research purposes',
              description: 'I need 5 more starfish samples.',
            ),
            Divider(),
            notif.Notification(
              name: 'Duff',
              post: 'Weapon Upgrade Available',
              description: 'Want me to craft something new for you?',
            ),
            Divider(),
            notif.Notification(
              name: 'Otto',
              post: 'Crops',
              description: 'Your crops are ready to harvest.',
            ),
            Divider(),
            notif.Notification(
              name: 'Dr.Bacon',
              post: 'Sea People',
              description: 'Have you seen any sea people lately?',
            ),
            Divider(),
            notif.Notification(
              name: 'Lois Crawford',
              post: 'Sushi Branch',
              description: 'The other branch is looking good.',
            ),
          ],
        ),
      ),
    );
  }
}
