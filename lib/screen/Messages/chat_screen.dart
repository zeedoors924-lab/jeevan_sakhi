import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/controller/chat_screen_controller.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';

class ChatScreen extends StatelessWidget {
  ChatScreen({super.key});

  final controller = Get.put(ChatScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomBackground(
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.only(top: 50, bottom: 10, left: 10, right: 20),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Get.back(),
                      icon: const Icon(Icons.arrow_back, color: Colors.black, size: 28),
                    ),
                    Stack(
                      children: [
                        CircleAvatar(radius: 25, child: Image.asset("assets/images/chat_placeholder.png",fit: BoxFit.cover,)),
                        Positioned(
                          bottom: 2,
                          right: 2,
                          child: Container(
                            height: 12,
                            width: 12,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Priya Reddy', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold)),
                        const Text('Online', style: TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 5),
                padding: const EdgeInsets.symmetric(vertical: 12,horizontal: 44),
                decoration: BoxDecoration(color: Colors.green.withOpacity(0.25),),
                child: const Row(
                  children: [
                    Icon(Icons.check, color: Colors.green, size: 20),
                    Expanded(
                      child: Text(
                        "Your interest has been accepted! You can now chat freely.",
                        style: TextStyle(color: Color(0xFF128807), fontSize: 12),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Obx(
                  () => ListView.builder(
                    padding: const EdgeInsets.all(15),
                    itemCount: controller.chatMessages.length,
                    itemBuilder: (context, index) {
                      var chat = controller.chatMessages[index];
                      bool isMe = chat['isMe'] as bool;
                      return _buildChatBubble(chat['text'].toString(), isMe, chat['time'].toString());
                    },
                  ),
                ),
              ),
              _buildInputSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChatBubble(String message, bool isMe, String time) {
    return Column(
      crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 10),
          padding: const EdgeInsets.all(12),
          constraints: const BoxConstraints(maxWidth: 280),
          decoration: BoxDecoration(
            color: isMe ? const Color(0xFFB31B1B) : Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
          ),
          child: Text(message, style: TextStyle(color: isMe ? Colors.white : Colors.black87, fontSize: 14)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
          child: Text(time, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        ),
      ],
    );
  }

  Widget _buildInputSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller.messageController,
              decoration: const InputDecoration(hintText: "Type a message....", border: InputBorder.none),
            ),
          ),
          GestureDetector(
            onTap: () => controller.sendMessage(),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: Color(0xFFB31B1B), borderRadius: BorderRadius.circular(10)),
              child: SvgPicture.asset('assets/svgs/send.svg'),
            ),
          ),
        ],
      ),
    );
  }
}
