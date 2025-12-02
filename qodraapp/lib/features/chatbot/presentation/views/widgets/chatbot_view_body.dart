import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/ai_bubble.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/send_text_row.dart';
import 'package:qodraapp/generated/l10n.dart';

class ChatBotViewBody extends StatelessWidget {
  const ChatBotViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
          itemCount: 2,
          itemBuilder: (context, index) {
            return AiBubble(
              msg: S.of(context).message,
            );
          },
        )),
       const SendTextRow(),
        SizedBox(
          height: 10.h,
        ),
      ],
    );
  }
}

