import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qodraapp/features/chatbot/domain/entities/messageEntity.dart';
import 'package:qodraapp/features/chatbot/presentation/manager/ai_cubit/ai_cubit.dart';
import 'package:qodraapp/features/chatbot/presentation/manager/ai_cubit/ai_states.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/ai_bubble.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/send_text_row.dart';
import 'package:qodraapp/features/chatbot/presentation/views/widgets/user_bubble.dart';

class ChatBotViewBody extends StatefulWidget {
  const ChatBotViewBody({super.key});

  @override
  State<ChatBotViewBody> createState() => _ChatBotViewBodyState();
}

class _ChatBotViewBodyState extends State<ChatBotViewBody> {
  TextEditingController textEditingController = TextEditingController();
  final List<MessageEntity> messages = [];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<AiCubit, AiStates>(
          builder: (context, state) {
            if (state is AiResponseSucsess) {
              messages.add(state.messageEntity);
            }
            return Expanded(
                child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return messages[index].isUser
                    ? UserBubble(msg: messages[index].message)
                    : AiBubble(msg: messages[index].message);
              },
            ));
          },
        ),
        SendTextRow(
          onPressed: () {
            setState(() {
              messages.add(MessageEntity(
                  isUser: true, message: textEditingController.text));
            });
            BlocProvider.of<AiCubit>(context)
                .getAiResponse(msg: textEditingController.text);
            //  print('${textEditingController.text}');
            textEditingController.clear();
          },
          textEditingController: textEditingController,
        ),
        SizedBox(
          height: 10.h,
        ),
      ],
    );
  }
}
