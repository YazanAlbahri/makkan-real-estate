import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/app_user.dart';
import '../../notifier/auth_notifier.dart';
import '../../providers/property_provider.dart';
import '../../widgets/message_input_filde.dart';

class MessageScreen extends ConsumerWidget {
  final int conversationId;
  final String userId;
  final String receiverName;

  const MessageScreen({super.key, required this.userId, required this.conversationId, required this.receiverName});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final messagesAsync = ref.watch(conversationMessagesProvider(conversationId));
    final authState = ref.watch(authNotifierProvider);
    final myId = authState.user?.id.toString();

    if (myId == null) {
      return const Scaffold(body: Center(child: Text("User not logged in")));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Chat with $receiverName"),
      ),
      body: Column(
        children: [
          Expanded(
            child: messagesAsync.when(
              data: (messages) {
                // ترتيب الرسائل بحيث تظهر الأحدث في الأسفل مع استخدام reverse: true
                final chatMessages = [...messages]
                  ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

                if (chatMessages.isEmpty) {
                  return const Center(child: Text("No messages yet. Say hi!"));
                }

                return ListView.builder(
                  reverse: true, // يبدأ من الأسفل
                  itemCount: chatMessages.length,
                  itemBuilder: (context, index) {
                    final message = chatMessages[index];
                    final isMe = message.senderId.toString() == myId;

                    return Align(
                      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isMe ? Colors.blue.shade400 : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Text(
                          message.message,
                          style: TextStyle(color: isMe ? Colors.white : Colors.black),
                        ),
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text("..")),
            ),
          ),
          MessageInputField(
            conversationId: conversationId,
          ),
        ],
      ),
    );
  }
}

String? getUserNameById({
  required String userId,
  required List<AppUser> users,
}) {
  try {
    final user = users.firstWhere(
      (u) => u.id == int.tryParse(userId),
      orElse: () => AppUser(id: 0, name: "Unknown"),
    );
    return user.name;
  } catch (e) {
    return "Unknown";
  }
}
