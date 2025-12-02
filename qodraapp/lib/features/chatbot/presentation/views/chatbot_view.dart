import 'package:flutter/material.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/chatbot_view_body.dart';

class ChatBotView extends StatelessWidget {
  const ChatBotView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: ChatBotViewBody(),
    );
  }
}
