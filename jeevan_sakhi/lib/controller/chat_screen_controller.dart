import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatScreenController extends GetxController {
  final TextEditingController messageController = TextEditingController();

  List<Map<String, dynamic>> chatMessages = [
    {"text": "Hi, I viewed your profile and found it interesting!", "isMe": false, "time": "10:40 AM"},
    {"text": "Would like to know more about you", "isMe": false, "time": "10:41 AM"},
    {"text": "Hello! thank you for your interest", "isMe": true, "time": "10:45 AM"},
    {"text": "I would love to connect. what would you like to know?", "isMe": true, "time": "10:45 AM"},
    {"text": "Tell me about your family and career plans", "isMe": false, "time": "10:47 AM"},
    {"text": "Sure i come from a small joint family currently working as a software engineer.", "isMe": true, "time": "10:50 AM"},
  ].obs;

  void sendMessage() {
    if (messageController.text.trim().isNotEmpty) {
      chatMessages.add({
        "text": messageController.text.trim(),
        "isMe": true,
        "time": "11:20 AM",
      });
      messageController.clear();
    }
  }
}