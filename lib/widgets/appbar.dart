import 'package:flutter/material.dart';

class CustomAppBarDash extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;

  const CustomAppBarDash(this.title, {super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 10);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 3,
      centerTitle: true,
      surfaceTintColor: Colors.transparent,

      /// LEFT ICON (PROFILE)
      leading: IconButton(
        icon: const Icon(Icons.person_outline),
        color: Colors.black87,
        onPressed: () {
          // Navigate to profile
        },
      ),

      /// TITLE
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.black87,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),

      /// RIGHT ICONS
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none),
          color: Colors.black87,
          onPressed: () {
            // Notifications
          },
        ),
        IconButton(
          icon: const Icon(Icons.more_vert),
          color: Colors.black87,
          onPressed: () {
            // Menu
          },
        ),
      ],
    );
  }
}
