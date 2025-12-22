import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/common/routes.dart';
import '../providers/auth_provider/auth_provider.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyMedium!.color;

    return Drawer(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            color: const Color(0xff5B86E5),
            child: const SafeArea(
              child: Row(
                children: [
                  CircleAvatar(child: Icon(Icons.person)),
                  SizedBox(width: 12),
                  Text("",
                      style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.person, color: textColor),
            title: Text("Profile", style: TextStyle(color: textColor)),
            onTap: () =>
                Navigator.pushNamed(context, CustomRoutes.profile),
          ),
          ListTile(
            leading: Icon(Icons.settings, color: textColor),
            title: Text("Settings", style: TextStyle(color: textColor)),
            onTap: () =>
                Navigator.pushNamed(context, CustomRoutes.settings),
          ),
          const Spacer(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Logout",
                style: TextStyle(color: Colors.red)),
            onTap: () async {
              Navigator.pop(context);

              final confirm = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text("Logout"),
                  content: const Text("Do you want to logout?"),
                  actions: [
                    TextButton(
                        onPressed: () =>
                            Navigator.pop(context, false),
                        child: const Text("Cancel")),
                    TextButton(
                        onPressed: () =>
                            Navigator.pop(context, true),
                        child: const Text("Logout")),
                  ],
                ),
              );

              if (confirm == true && context.mounted) {
                await context.read<AuthProvider>().logout();
                Navigator.pushNamedAndRemoveUntil(
                    context, CustomRoutes.login, (_) => false);
              }
            },
          ),
        ],
      ),
    );
  }
}
