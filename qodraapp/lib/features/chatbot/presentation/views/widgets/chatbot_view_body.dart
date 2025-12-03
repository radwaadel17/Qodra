import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/ai_bubble.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/send_text_row.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/user_bubble.dart';

class ChatBotViewBody extends StatefulWidget {
  const ChatBotViewBody({super.key});

  @override
  State<ChatBotViewBody> createState() => _ChatBotViewBodyState();
}

class _ChatBotViewBodyState extends State<ChatBotViewBody> {
  final List<Widget> test = const [
    AiBubble(
        msg:
            'أهلاً بيك! أنا مساعدك الذكي، جاهز أجاوبك على كل الأسئلة المهمة عن سيارتك وخدمات الورشة. مرحبًا! اسألني عن الصيانة، المواعيد، أو العروض المتاحة، وأنا هجاوبك فورًا'),
    UserBubble(
      msg: 'ما افضل نوع زيت',
    ) ,
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
            child: ListView.builder(
          itemCount: test.length,
          itemBuilder: (context, index) {
            return test[index];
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
