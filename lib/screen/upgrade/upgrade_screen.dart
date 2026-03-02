import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/controller/upgrade_controller.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';

class UpgradeScreen extends StatelessWidget {
  UpgradeScreen({super.key});

  final controller = Get.put(UpgradeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: CustomBackground(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 50, bottom: 40),
              color: const Color(0xFFB31B1B),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () => Get.back(),
                      icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: const BoxDecoration(color: Color(0xFFFFA23A), shape: BoxShape.circle),
                    child: Padding(
                      padding: const EdgeInsets.all(5),
                      child: SvgPicture.asset("assets/svgs/premium.svg",height: 22,),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Upgrade to Premium",
                    style: GoogleFonts.playfairDisplay(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Text("Get unlimited access to all features", style: GoogleFonts.inter(fontSize: 16, color: Colors.white.withOpacity(0.9))),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: controller.plans.length,
                itemBuilder: (context, index) {
                  var plan = controller.plans[index];
                  return Obx(() {
                    bool isSelected = controller.selectedPlan.value == index;
                    return GestureDetector(
                      onTap: () {
                        controller.selectedPlan.value = index;
                      },
                      child: _buildPlanCard(plan, isSelected),
                    );
                  });
                },
              ),
            ),
            _buildPaymentSummary(),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanCard(Map plan, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isSelected ? const Color(0xFFB31B1B) : Colors.transparent, width: 1.5),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.25), blurRadius: 4)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(plan['duration'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("₹ ${plan['price']}", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("₹ ${plan['monthly']}", style: const TextStyle(color: Colors.grey)),
              Text(
                plan['discount'],
                style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentSummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.white,
      child: Obx(() {
        var selected = controller.plans[controller.selectedPlan.value];
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Total Amount", style: TextStyle(color: Colors.grey)),
                Text(
                  "₹ ${selected['originalPrice']}",
                  style: const TextStyle(decoration: TextDecoration.lineThrough, color: Colors.grey),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("₹ ${selected['price']}", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text(
                  "Save ${selected['discount']}",
                  style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB31B1B),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text(
                    "Continue to Payment",
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
