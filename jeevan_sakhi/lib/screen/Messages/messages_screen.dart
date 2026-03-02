import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/controller/messages_screen_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';

class MessagesScreen extends StatelessWidget {
  MessagesScreen({super.key});

  final controller = Get.put(MessagesScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomBackground(
        child: Column(
          children: [
            Container(
              height: 120,
              padding: const EdgeInsets.only(top: 40, left: 10),
              color: const Color(0xFFB31B1B),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.arrow_back, color: Colors.white,size: 28),
                  ),
                  Text(
                    'Messages',
                    style: GoogleFonts.playfairDisplay(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                children: [
                  Container(
                    padding: const EdgeInsets.all(15),
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: Colors.orange,
                          child: Text("5", style: TextStyle(color: Colors.white)),
                        ),
                        const SizedBox(width: 15),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Chat Requests", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                              Text("New interest requests", style: TextStyle(color: Colors.grey,fontSize: 14)),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_forward_ios, size: 26, color: Color(0xFF6B6666)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),

                  ...List.generate(
                    controller.chats.length,
                    (index) => Column(
                      children: [
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: GestureDetector(
                            onTap: () {
                              Get.toNamed(Routes.chatScreen);
                            },
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: CircleAvatar(
                                radius: 28,
                                backgroundColor: Colors.grey,
                                child: Image.asset('assets/images/chat_placeholder.png', fit: BoxFit.cover),
                              ),
                              title: Text(controller.chats[index]['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                              subtitle: Text(controller.chats[index]['msg'], maxLines: 1),
                              trailing: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(controller.chats[index]['time'], style: const TextStyle(fontSize: 12, color: Colors.grey)),
                                  if (controller.chats[index]['unread'].isNotEmpty)
                                    Container(
                                      margin: const EdgeInsets.only(top: 5),
                                      padding: const EdgeInsets.all(6),
                                      decoration: const BoxDecoration(color: Color(0xFFB31B1B), shape: BoxShape.circle),
                                      child: Text(controller.chats[index]['unread'], style: const TextStyle(color: Colors.white, fontSize: 10)),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
