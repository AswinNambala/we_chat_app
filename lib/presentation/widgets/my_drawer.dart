import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:we_chat_app/presentation/page/home_page.dart';
import 'package:we_chat_app/presentation/page/setting_page.dart';
import 'package:we_chat_app/business/service/auth/auth_services.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});
  void signOut() {
    final auth = AuthService();
    auth.signOutAccount();
    log('Sign out completed');
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                const SizedBox(
                  height: 40,
                ),
                Icon(
                  Icons.message_outlined,
                  size: 55,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(
                  height: 30,
                ),
                Card(
                    child: GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (ctx) => const HomePage()));
                  },
                  child: ListTile(
                    leading: Icon(
                      Icons.home,
                      color: Theme.of(context).colorScheme.primary,
                      size: 30,
                    ),
                    trailing: const Text(
                      'H O M E',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ),
                )),
                const SizedBox(
                  height: 10,
                ),
                Card(
                    child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (ctx) => const SettingPage()));
                  },
                  child: ListTile(
                    leading: Icon(
                      Icons.settings,
                      color: Theme.of(context).colorScheme.primary,
                      size: 30,
                    ),
                    trailing: const Text(
                      'S E T T I N G',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ),
                )),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Card(
                    child: GestureDetector(
                  onTap: signOut,
                  child: ListTile(
                    leading: Icon(
                      Icons.logout,
                      color: Theme.of(context).colorScheme.primary,
                      size: 30,
                    ),
                    trailing: const Text(
                      'L O G O U T',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ),
                )),
              ],
            )
          ],
        ),
      ),
    );
  }
}
