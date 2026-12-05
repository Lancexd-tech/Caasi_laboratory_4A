import 'package:Caasi_mobprog_4A/widgets/custom_info.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationItem {
  final String name;

  final String description;

  final String post;

  final String? profileImage;

  const NotificationItem({
    required this.name,

    required this.description,

    required this.post,

    this.profileImage,
  });
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<NotificationItem> _notifications = const [
    NotificationItem(
      name: 'Merla Santos',

      description: 'liked: "#Relate"',

      post: 'aral ng aral hanggang hatinggabi',

      profileImage:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQakfVmq_JAAkZ8sPtsNIHdn492VILg2uvslwDI7iA_JQ&s=10',
    ),

    NotificationItem(
      name: 'Khyle Mendez',

      description: 'commented: "Deserve mo yung iced coffee!"',

      post: 'after a long day starbucks muna',

      profileImage:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvjioyUNJLVtxae5dtPEfdVnfWWud4dVDI78aIU1Sn5A&s=10',
    ),
    NotificationItem(
      name: 'Paolo Reyes',

      description: 'shared: "na-late tuloy ako"',

      post: 'Jusko sira nanaman LRT',

      profileImage:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSuiSYxoAB6LZPKBbTDFZfQ9OSYruW_Luj6PGx5ADwWbw&s=10',
    ),

    NotificationItem(
      name: 'Darren dela Cruz',

      description: 'reacted to your post: "Solid!"',

      post: 'new pc build for gaming and streaming',

      profileImage:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSEE1qcdqLmdkSnIz-6VIUYjmROoh0RMxNizgKtFXgVrA&s=10',
    ),

    NotificationItem(
      name: 'Leni Bautista',

      description: 'commented: "Huy sama ako next weekend"',

      post: 'ATM cloud 9 Antipolo',

      profileImage:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKEJs5pgxPKzBlhjmkxFpgts3-Q2VxSqZXW89xWeYv5g&s=10',
    ),
    NotificationItem(
      name: 'John Villanueva',

      description: 'liked: "Ganda ng view"',

      post: 'mamumundok uli',

      profileImage:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRm0I3DGPtBiY1tX3bdhUpvt34nHh22hOazdHQNqSS9rA&s=10',
    ),
    NotificationItem(
      name: 'Rene Pascual',

      description: 'reacted to your post: "Nice shot"',

      post: 'Me and my dog',

      profileImage:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS4bUYLphkXcu8-D9pZ7pcNPGw8zCvb3cK_GY8iyTv8iQ&s=10',
    ),
    NotificationItem(
      name: 'Tanya Santos',

      description: 'commented: "Antok pa ako"',

      post: 'sobrang lamig naman dito sa Baguio',

      profileImage:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQuKnYRfaNKIIf59jJgF8SL0zsErAL_nELyekT5ZcyWoA&s=10',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF0FDFA),

      width: ScreenUtil().screenWidth,

      child: ListView.builder(
        itemCount: _notifications.length,

        itemBuilder: (context, index) {
          final item = _notifications[index];

          return CustomInfo(
            name: item.name,

            post: item.post,

            description: item.description,

            profileImage: item.profileImage,
          );
        },
      ),
    );
  }
}
