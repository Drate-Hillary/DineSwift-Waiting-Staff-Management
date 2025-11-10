import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/features/localization/screens/widgets/chat/chat.dart';
import 'package:waiting_staff_mgt/features/localization/screens/widgets/chat/customer_chat_hub.dart';
import 'package:waiting_staff_mgt/util/constants/image_strings.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f7f8),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80), 
        child: ChatSelectionHeader()
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Question
          ChatSelectionQuestion(),
          SizedBox(height: 16,),
          // Card 1 - Chat with Customer
          ChatSelectionCustomer(),
          SizedBox(height: 8,),
          // Card 2 - Chat with Manager
          ChatSelectionManager(),
          // Back to Home
          BackToHome(),
        ],
      ),
    );
  }
}

class BackToHome extends StatelessWidget {
  const BackToHome({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.pop(context);
      },
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Iconsax.arrow_left,
            color: Color(0xff136dec),
          ),
          SizedBox(width: 10),
          Text(
            "Back to Home",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color(0xff136dec),
            ),
          ),
        ],
      ),
    );
  }
}

class ChatSelectionManager extends StatelessWidget {
  const ChatSelectionManager({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Color(0xffcbd5e1)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: const Color(0x1A136dec),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Center(
              child: Icon(
                Icons.verified_user_sharp,
                color: const Color(0xff136dec),
              )
            ),
          ),
          const SizedBox(width: 16),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Chat with Manager",
                style: TextStyle(
                  fontSize: 15.9,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff0f172a),
                ),
              ),
              Text(
                "Contact a supervisor for assistance",
                style: TextStyle(
                  fontSize: 13.8,
                  color: Color(0xff64748b),
                ),
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: (){
              Get.to(()=> Chat());
            },
            icon: Icon(
              Iconsax.arrow_right_2,
              color: Color(0xff136dec),
              size: 24,
            )
          ),
          SizedBox(width: 8,)
        ],
      ),
    );
  }
}

class ChatSelectionCustomer extends StatelessWidget {
  const ChatSelectionCustomer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Color(0xffcbd5e1)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          Icon(
            Iconsax.user,
            color: const Color(0xff136dec),
          ),
          const SizedBox(width: 16),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Chat with Customer",
                style: TextStyle(
                  fontSize: 15.9,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff0f172a),
                ),
              ),
              Text(
                "Start a conversation with a guest",
                style: TextStyle(
                  fontSize: 13.8,
                  color: Color(0xff64748b),
                ),
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: (){
              Get.to(()=> CustomerChatHub());
            },
            icon: Icon(
              Iconsax.arrow_right_2,
              color: Color(0xff136dec),
              size: 24,
            )
          ),
          SizedBox(width: 8,)
        ],
      ),
    );
  }
}

class ChatSelectionQuestion extends StatelessWidget {
  const ChatSelectionQuestion({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Text(
        "Who would you like to message?",
        style: TextStyle(
          fontSize: 16,
          color: Color(0xff334155),
        ),
      );
  }
}

class ChatSelectionHeader extends StatelessWidget {
  const ChatSelectionHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
          height: 70,
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(
              bottom: BorderSide(color: Color(0xffe2e8f0)),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: (){
                    Get.back();
                  }, 
                  icon: Icon(Iconsax.arrow_left),
                  iconSize: 25,
                )
                ,
                const Text(
                  "Chat Selection",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff0f172a),
                  ),
                ),
                const CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage(ImageStrings.waitingStaff),
                )
              ],
            ),
          ),
        ),
    );
  }
}
