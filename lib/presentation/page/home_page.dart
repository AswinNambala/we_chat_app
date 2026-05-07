import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:we_chat_app/presentation/widgets/my_drawer.dart';
import 'package:we_chat_app/presentation/widgets/my_loading.dart';
import 'package:we_chat_app/presentation/widgets/my_text_feild.dart';
import 'package:we_chat_app/presentation/page/chat_page.dart';
import 'package:we_chat_app/business/service/auth/auth_services.dart';
import 'package:we_chat_app/business/service/chat/chat_services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AuthService auth = AuthService();
  final ChatServices chat = ChatServices();
  final TextEditingController searchCtrl = TextEditingController();

  late Stream<List<Map<String, dynamic>>> userList;

  @override
  void initState() {
    super.initState();

    userList = chat.searchUserWithEmail(searchCtrl.text);

    searchCtrl.addListener(() {
      setState(() {
        userList = chat.searchUserWithEmail(searchCtrl.text);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
      ),
      drawer: const MyDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            AllTextFormField(
              controller: searchCtrl,
              hint: 'Search email id . . .',
              preffixIcon: Icon(
                Icons.search,
                color: Theme.of(context).colorScheme.primary,
              ),
              obscureText: false,
            ),
            const SizedBox(height: 20),
            Expanded(child: buildUserList()),
          ],
        ),
      ),
    );
  }

  Widget buildUserList() {
    return StreamBuilder<List<Map<String, dynamic>>>(
      stream: userList,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(child: Text('Error in Fetching User'));
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return myLoadingScreen(context);
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(
            child: Text(
              "No users found.",
              style: TextStyle(
                fontSize: 18,
                color: Theme.of(context).textTheme.bodyMedium!.color,
              ),
            ),
          );
        }

        final users = snapshot.data!;

        return ListView.separated(
          itemCount: users.length,
          separatorBuilder: (_, __) => const SizedBox(height: 2),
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
              child: buildUserListItems(userData, context),
            );
          },
        );
      },
    );
  }

  Widget buildUserListItems(
      Map<String, dynamic> userData, BuildContext context) {
    final currentUser = auth.getCurrentUser();

    if (userData['email'] == currentUser!.email) {
      return const SizedBox.shrink();
    }

    String username = userData['email'].split('@')[0];
    String time = DateFormat('hh:mm a').format(DateTime.now());

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (ctc) => ChatPage(
                userEmail: userData['email'],
                userId: userData['uid'],
              ),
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
                style: const TextStyle(color: Colors.white),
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
            subtitle: StreamBuilder<String>(
              stream: chat.getLastMessage(
                auth.getCurrentUser()!.uid,
                userData['uid'],
              ),
              builder: (context, snapshot) {
                return Text(
                  snapshot.data ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Theme.of(context).textTheme.bodyMedium!.color,
                    fontSize: 13,
                  ),
                );
              },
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