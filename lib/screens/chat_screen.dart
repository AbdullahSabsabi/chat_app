import 'package:chatapp/constants.dart';
import 'package:chatapp/models/message.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../widgets/chat_bubble.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatScreen extends StatefulWidget {
  @override
  State<ChatScreen> createState() => _ChatScreenState();
  static String nameScreen = 'ChatScreen';
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  CollectionReference messages =
      FirebaseFirestore.instance.collection(Kmessages);
  ScrollController controllerlistview = ScrollController();
  TextEditingController controller = TextEditingController();

  Widget build(BuildContext context) {
    final email = ModalRoute.of(context)?.settings.arguments?.toString() ?? '';

    return StreamBuilder<QuerySnapshot>(
      stream: messages.orderBy(Kcreatedat, descending: true).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<Message> listmessages = [];
          for (int i = 0; i < snapshot.data!.docs.length; i++) {
            listmessages.add(Message.fromJson(snapshot.data!.docs[i]));
          }
          return Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: kPrimaryColor,
              title:
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Image.asset(
                  Klogo,
                  height: 50,
                ),
                Text(
                  '  Chat',
                  style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                      fontSize: 25),
                ),
              ]),
            ),
            body: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                      reverse: true,
                      controller: controllerlistview,
                      itemCount: listmessages.length,
                      itemBuilder: (context, index) => listmessages[index].id ==
                              email
                          ? ChatBubble(message: listmessages[index])
                          : ChatBubbleForFriend(message: listmessages[index])),
                ),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: TextFormField(
                    controller: controller,
                    onFieldSubmitted: (value) => {sendMessage(value, email)},
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        onPressed: () {
                          sendMessage(controller.text, email);
                        },
                        icon: Icon(
                          Icons.send,
                        ),
                        color: kPrimaryColor,
                      ),
                      hintText: 'Send Message',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: kPrimaryColor),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }
      },
    );
  }

  void sendMessage(String value, String email) {
    if (value.trim().isNotEmpty) {
      messages.add({
        Kmessage: value.trim(),
        Kcreatedat: DateTime.now(),
        Kid: email,
      });
      controller.clear();
      controllerlistview.animateTo(
        0,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }
}
