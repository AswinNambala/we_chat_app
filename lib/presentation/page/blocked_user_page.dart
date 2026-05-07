import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:we_chat_app/presentation/widgets/my_dialog_box.dart';
import 'package:we_chat_app/business/service/auth/auth_services.dart';
import 'package:we_chat_app/business/service/chat/chat_services.dart';

class BlockedUserPage extends StatelessWidget {
  BlockedUserPage({super.key});

  final AuthService auth = AuthService();
  final ChatServices chat = ChatServices();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: const Text('Blocked User Lists'),
        centerTitle: true,
      ),
      body: buildBlockedUserList(),
    );
  }

  Widget buildBlockedUserList() {
    final userId = auth.getCurrentUser()!.uid;

    return StreamBuilder<List<Map<String, dynamic>>>(
      stream: chat.getBlockedUserList(userId),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(
            child: Text('Error in Fetching User'),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(width: 10),
                Text('Loading . . .'),
              ],
            ),
          );
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(
            child: Text(
              "No blocked users found.",
              style: TextStyle(
                fontSize: 18,
                color: Theme.of(context).textTheme.bodyMedium!.color,
              ),
            ),
          );
        }

        final users = snapshot.data!;

        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 10),
          itemCount: users.length,
          itemBuilder: (context, index) {
            final userData = users[index];

            return TweenAnimationBuilder(
              duration: Duration(milliseconds: 300 + (index * 50)),
              tween: Tween<double>(begin: 0, end: 1),
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, 30 * (1 - value)),
                    child: child,
                  ),
                );
              },
              child: Column(
                children: [
                  buildBlockedUserListItems(userData, context),
                  const SizedBox(height: 2),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget buildBlockedUserListItems(
      Map<String, dynamic> userData, BuildContext context) {
    String username = userData['email'].split('@')[0];
    String time = DateFormat('hh:mm a').format(DateTime.now());

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => WarningDialogBox(
              buttonText: 'Unblock',
              title: 'Unblock User',
              contentText:
                  'Are you sure about unblocking ${userData['email']} user',
              onPressfunction: () {
                ChatServices().unBlockUserId(userData['uid']);
                Navigator.pop(context);
              },
            ),
          );
        },
        child: Card(
          color: Theme.of(context).colorScheme.secondary,
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            leading: CircleAvatar(
              radius: 25,
              backgroundColor: Colors.indigo,
              child: Text(
                username[0].toUpperCase(),
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
            title: Text(
              username,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Theme.of(context).textTheme.bodyMedium!.color,
              ),
            ),
            subtitle: Text(
              'Blocked User',
              style: TextStyle(
                fontSize: 11,
                color: Theme.of(context).textTheme.bodyMedium!.color,
              ),
            ),
            trailing: Text(
              time,
              style: TextStyle(
                fontSize: 11,
                color: Theme.of(context).textTheme.bodyMedium!.color,
              ),
            ),
          ),
        ),
      ),
    );
  }
}