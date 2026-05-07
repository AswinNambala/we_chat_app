import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:we_chat_app/presentation/widgets/my_dialog_box.dart';
import 'package:we_chat_app/presentation/widgets/my_loading.dart';
import 'package:we_chat_app/presentation/widgets/my_snack_bar.dart';
import 'package:we_chat_app/presentation/widgets/my_text_feild.dart';
import 'package:we_chat_app/presentation/page/home_page.dart';
import 'package:we_chat_app/business/service/auth/auth_services.dart';
import 'package:we_chat_app/business/service/chat/chat_services.dart';

class ChatPage extends StatelessWidget {
  final String userEmail;
  final String userId;
  ChatPage({super.key, required this.userEmail, required this.userId});

  final TextEditingController messageCtrl = TextEditingController();
  final AuthService auth = AuthService();
  final ChatServices chat = ChatServices();
  void sendMessage() async {
    if (messageCtrl.text.isNotEmpty) {
      await chat.sendMessage(messageCtrl.text, userId);
      messageCtrl.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    String headTitle = userEmail.split('@')[0];
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text(headTitle),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(child: buildMessageList()),
          AllTextFormField(
            controller: messageCtrl,
            obscureText: false,
            hint: 'Type a Message',
            preffixIcon: const Icon(Icons.message),
            suffixIcon: IconButton(
                onPressed: sendMessage, icon: const Icon(Icons.send)),
          )
        ],
      ),
    );
  }

  Widget buildMessageList() {
    String senderId = auth.getCurrentUser()!.uid;
    return StreamBuilder(
        stream: chat.getMessages(userId, senderId),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Error'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return myLoadingScreen(context);
          }
          return ListView(
            children: snapshot.data!.docs
                .map((doc) => buildMessageItems(doc, context))
                .toList(),
          );
        });
  }

  void showOptionBox(BuildContext context, String messageId, String userId) {
    showBottomSheet(
        backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
        context: context,
        builder: (context) {
          return Padding(
            padding: const EdgeInsets.all(15),
            child: SafeArea(
                child: Wrap(
              children: [
                Card(
                  color: Theme.of(context).colorScheme.secondary,
                  child: ListTile(
                    leading: const Icon(Icons.flag_rounded),
                    title: Text(
                      'Report User',
                      style: TextStyle(
                          color: Theme.of(context).textTheme.bodyMedium!.color),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      showDialog(
                          context: context,
                          builder: (context) => WarningDialogBox(
                                buttonText: 'Report',
                                title: 'Report User',
                                contentText:
                                    'Are you sure about reporting this user',
                                onPressfunction: () {
                                  ChatServices().reportUser(messageId, userId);
                                  Navigator.pop(context);
                                  showAwesomeSnackBar(context,
                                      title: 'Report User',
                                      message:
                                          '$userEmail is reported to the authority',
                                      colorType: ContentType.failure);
                                },
                              ));
                    },
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Card(
                  color: Theme.of(context).colorScheme.secondary,
                  child: ListTile(
                    leading: const Icon(Icons.block),
                    title: Text(
                      'Block User',
                      style: TextStyle(
                          color: Theme.of(context).textTheme.bodyMedium!.color),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      showDialog(
                          context: context,
                          builder: (context) => WarningDialogBox(
                                buttonText: 'Block',
                                title: 'Block User',
                                contentText:
                                    'Are you sure about blocking this user',
                                onPressfunction: () {
                                  ChatServices().blockedUserId(userId);
                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (ctx) => const HomePage()));
                                          showAwesomeSnackBar(context, 
                                          title: 'Block User', 
                                          message: '$userEmail is blocked to the authority', 
                                          colorType: ContentType.success);
                                  
                                },
                              ));
                    },
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Card(
                  color: Theme.of(context).colorScheme.secondary,
                  child: ListTile(
                    leading: const Icon(Icons.cancel_outlined),
                    title: Text(
                      'Cancel',
                      style: TextStyle(
                          color: Theme.of(context).textTheme.bodyMedium!.color),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            )),
          );
        });
  }

  void reportUserMethod(
      BuildContext context, String messageId, String userId) {}

  Widget buildMessageItems(DocumentSnapshot doc, BuildContext context) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    bool isCurrentUser = data['senderId'] == auth.getCurrentUser()!.uid;
    var aligment = isCurrentUser ? Alignment.centerRight : Alignment.centerLeft;
    Timestamp timestamp = data['timestamp'];
    final DateTime dateTime = timestamp.toDate();
    String time = DateFormat('hh:mm a').format(dateTime);
    // String date = DateFormat('dd/MM/yyyy').format(dateTime);

    return Container(
        alignment: aligment,
        child: Column(
          crossAxisAlignment:
              isCurrentUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onLongPress: () {
                showOptionBox(context, doc.id, userId);
              },
              child: Container(
                  padding: const EdgeInsets.all(10),
                  margin:
                      const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                  constraints: const BoxConstraints(maxWidth: 250),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onPrimary,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 6,
                        spreadRadius: 1,
                        offset: const Offset(2, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        data['message'],
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        time,
                        style: const TextStyle(fontSize: 11),
                      )
                    ],
                  )),
            ),
          ],
        ));
  }
}