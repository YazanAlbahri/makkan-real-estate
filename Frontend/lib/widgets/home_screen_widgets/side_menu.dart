import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../screens/in_screen/login_screen.dart';
import '../../screens/my_properties_screen.dart';

import '../../notifier/auth_notifier.dart';

class SideMenu extends ConsumerWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifierProvider);
    final user = authState.user;
    return user == null ?
        const Drawer(
          child: DrawerHeader(
          decoration:  BoxDecoration(
            color: Colors.blue
          ), child: Text("log in first ",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
        ))
              :
    Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
           DrawerHeader(
            decoration: const BoxDecoration(
              color: Color(0xff1b7b94),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage('assets/profile.png'), // صورة البروفايل
                ),
                const SizedBox(height: 10),
                Text(
                  user.name ?? "no name",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
                Text(
                  user.email ?? "no email",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home_work),
            title: const Text('My Properties'),
            onTap: () {
              Navigator.pop(context); // إغلاق المنيو أولاً
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MyPropertiesScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.folder_shared),
            title: const Text('Shared with me'),
            onTap: () {
              // إجراء عند النقر
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.star),
            title: const Text('Started'),
            onTap: () {
              // إجراء عند النقر
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.access_time),
            title: const Text('Recent'),
            onTap: () {
              // إجراء عند النقر
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.offline_bolt),
            title: const Text('Offline'),
            onTap: () {
              // إجراء عند النقر
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.upload),
            title: const Text('Uploads'),
            onTap: () {
              // إجراء عند النقر
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.backup),
            title: const Text('Backups'),
            onTap: () {
              // إجراء عند النقر
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete),
            title: const Text('Trash'),
            onTap: () {
              // إجراء عند النقر
              Navigator.pop(context);
            },
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            width: double.infinity,
            color: Colors.black87,
            height: 1,
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings \$ Account'),
            onTap: () {
              // إجراء عند النقر
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout', style: TextStyle(color: Colors.red)),
            onTap: () {
              ref.read(authNotifierProvider.notifier).logout(context);
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
                return const LoginScreen();
              },));
            },
          ),
        ],
      ),
    );
  }
}