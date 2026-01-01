import 'package:flutter/material.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/ai_bubble.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/user_bubble.dart';

class Message extends StatelessWidget {
  const Message({super.key, required this.msg, required this.isUser});
  final String msg;
  final bool isUser;
  @override
  Widget build(BuildContext context) {
    return isUser ? UserBubble(msg: msg) : AiBubble(msg: msg);
  }
}
