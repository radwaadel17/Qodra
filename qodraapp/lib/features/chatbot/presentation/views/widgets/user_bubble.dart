import 'package:flutter/widgets.dart';
import 'package:qodraapp/core/utlis/appImages.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/ai_message.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/ai_photo.dart';

class UserBubble extends StatelessWidget {
  const UserBubble({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        ChatPhoto(img: Assets.imagesUser),
          Message(isArabic: true, message: 'hjkljlkljlkkjlkjli'),
          //ChatPhoto(img: Assets.imagesUser)
      ], 
    );
  }
}