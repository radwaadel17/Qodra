import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/core/utlis/constants.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/custom_chat_text_field.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/send_container.dart';

class ChatBotViewBody extends StatelessWidget {
  const ChatBotViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
            child: ListView.builder(
          itemCount: 5,
          itemBuilder: (context, index) {
            return Container();
          },
        )),
        Padding(
          padding: edgeInsets,
          child: Row(
            children: [
              const Expanded(
                  child: CustomChatTextField(txt: 'اكتب سؤالك هنا .....')),
              SizedBox(width: 5.h,),
              const SendContainer(),
            ],
          ),
        ),
        SizedBox(
          height: 10.h,
        ),
      ],
    );
  }
}
