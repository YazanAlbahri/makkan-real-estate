import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../notifier/auth_notifier.dart';
import '../providers/property_provider.dart';

class MessageInputField extends ConsumerStatefulWidget {
  final int  conversationId;

  const MessageInputField({super.key, required this.conversationId});

  @override
  ConsumerState<MessageInputField> createState() =>
      _MessageInputFieldState();
}

class _MessageInputFieldState
    extends ConsumerState<MessageInputField> {
  final TextEditingController _controller = TextEditingController();

  void _send() async {
    if (_controller.text.trim().isEmpty) return;

    final authState = ref.read(authNotifierProvider);
    final token = authState.token;

    if (token == null) return;

    await ref.read(chatProvider).sendChatMessage(
      widget.conversationId,
      _controller.text,
      token,
    );

    _controller.clear();

    // 🔥 تحديث الرسائل بعد الإرسال
    ref.invalidate(conversationMessagesProvider(
        widget.conversationId));
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: "Type a message...",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send, color: Colors.blue),
            onPressed: _send,
          ),
        ],
      ),
    );
  }
}
