import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/controller/interests_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';

class InterestsScreen extends StatelessWidget {
  InterestsScreen({super.key});

  final controller = Get.put(InterestsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: CustomBackground(child: Column(
        children: [
          buildHeader(),
          buildTabBar(),
          Expanded(
            child: Obx(() {
              if (controller.activeTab.value == 0) return buildReceivedTab();
              if (controller.activeTab.value == 1) return buildSentTab();
              return buildShortlistTab();
            }),
          ),
        ],
      )),
    );
  }

  Widget buildHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 60),
      color: const Color(0xFFB31B1B),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ),
              Text(
                "Interests & Shortlist",
                style: GoogleFonts.playfairDisplay(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(bottom: 25, left: 15, right: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                statBox("8", "Received"),
                statBox("5", "Sent"),
                statBox("12", "Shortlisted"),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget statBox(String count, String label) {
    return Container(
      width: 85,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            count,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFFB31B1B),
            ),
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 14, color: Color(0xFFB31B1B)),
          ),
        ],
      ),
    );
  }

  Widget buildTabBar() {
    return Container(
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Obx(() => Row(
        children: [
          tabItem("Received", 0),
          tabItem("Sent", 1),
          tabItem("Shortlist", 2),
        ],
      )),
    );
  }

  Widget tabItem(String title, int index) {
    bool isSelected = controller.activeTab.value == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.activeTab.value = index,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: isSelected ? Colors.black : Colors.grey.shade600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildReceivedTab() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      itemCount: controller.receivedList.length,
      itemBuilder: (context, index) => profileCard(
        controller.receivedList[index],
        actions: [
          actionBtn("Decline", isOutlined: true),
          const SizedBox(width: 10),
          actionBtn("Accept"),
        ],
      ),
    );
  }

  Widget buildSentTab() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      itemCount: controller.sentList.length,
      itemBuilder: (context, index) {
        var data = controller.sentList[index];
        bool isAccepted = data['status'] == "Accepted";
        return profileCard(
          data,
          statusTag: data['status'],
          actions: [
            if (isAccepted)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 76),
                child: actionBtn("Start Chat", width: double.infinity),
              )
            else
              const SizedBox.shrink(),
          ],
        );
      },
    );
  }

  Widget buildShortlistTab() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      itemCount: controller.shortlist.length,
      itemBuilder: (context, index) => profileCard(
        controller.shortlist[index],
        actions: [
          actionBtn("Remove", isOutlined: true),
          const SizedBox(width: 10),
          actionBtn("Send Interest"),
        ],
      ),
    );
  }

  Widget profileCard(Map data, {List<Widget>? actions, String? statusTag}) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(Routes.profileViewScreen);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    "assets/images/chat_placeholder.png",
                    height: 60,
                    width: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            data['name'],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (statusTag != null)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: statusTag == "Accepted" ? const Color(0xFFC1FCC4) : const Color(0xFFFFE5CC),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                statusTag,
                                style: TextStyle(
                                  fontSize: 10,
                                  color: statusTag == "Accepted" ? const Color(0xFF128807) : const Color(0xFFFF9933),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                        ],
                      ),
                      Text(
                        "${data['age']}. ${data['job']}",
                        style: const TextStyle(fontSize: 13, color: Colors.grey),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.access_time, size: 12, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(
                            data['time'],
                            style: const TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
            if (actions != null && actions.isNotEmpty) ...[
              const SizedBox(height: 15),
              Row(
                children: actions.map((w) => w is Expanded || w is SizedBox
                    ? w
                    : Expanded(child: w)
                ).toList(),
              ),
            ]
          ],
        ),
      ),
    );
  }

  Widget actionBtn(String label, {bool isOutlined = false, double? width}) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: isOutlined ? Colors.white : const Color(0xFFB31B1B),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFB31B1B)),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(
          color: isOutlined ? const Color(0xFFB31B1B) : Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}