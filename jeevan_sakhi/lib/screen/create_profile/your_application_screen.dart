import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jeevan_sakhi/controller/profile_steps/address_info_controller.dart';
import 'package:jeevan_sakhi/controller/profile_steps/application_info_controller.dart';
import 'package:jeevan_sakhi/controller/profile_steps/education_details_controller.dart';
import 'package:jeevan_sakhi/controller/profile_steps/family_detail_controller.dart';
import 'package:jeevan_sakhi/controller/profile_steps/life_style_controller.dart';
import 'package:jeevan_sakhi/controller/profile_steps/partner_preference_controller.dart';
import 'package:jeevan_sakhi/controller/profile_steps/personal_details_controller.dart';
import 'package:jeevan_sakhi/controller/profile_steps/religion_caste_controller.dart';
import 'package:jeevan_sakhi/controller/profile_steps/uploads_controller.dart';
import 'package:jeevan_sakhi/controller/profile_steps/your_application_controller.dart';
import 'package:jeevan_sakhi/routes/app_routes.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_appbar.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_background.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_button.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_dropdown.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_info_tile.dart';
import 'package:jeevan_sakhi/screen/widgets/custom_text_field.dart';

class YourApplicationInfoScreen extends StatelessWidget {
  YourApplicationInfoScreen({super.key});

  // final controller = Get.put(ApplicationFormController());

  final personal = Get.find<PersonalDetailsController>();
  final religion = Get.find<ReligionCasteController>();
  final address = Get.find<AddressInfoController>();
  final appInfo = Get.find<ApplicationInfoController>();
  final life = Get.find<LifestyleController>();
  final edu = Get.find<EducationDetailsController>();
  final family = Get.find<FamilyDetailsController>();
  final partner = Get.find<PartnerPreferenceController>();
  final uploads = Get.find<UploadsController>();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      body: CustomBackground(
        child: Column(
          children: [
            customAppbar(height: height, title: "Your Application"),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Personal Details", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingSymmetric(vertical: 30),

                    const SizedBox(height: 20),

                    customInfoTile(title: "Marital Status", value: personal.maritalStatus.value),

                    customInfoTile(title: "Height", value: personal.height.value),

                    customInfoTile(title: "Blood Group", value: personal.bloodGroup.value),

                    customInfoTile(title: "Mother Tongue", value: personal.motherTongue.value),

                    customInfoTile(title: "Health Condition", value: personal.healthCondition.value),

                    customInfoTile(title: "Complexion", value: personal.complexion.value),

                    customInfoTile(title: "Date Of Birth", value: personal.dobController.text),

                    customInfoTile(title: "Time Of Birth", value: personal.timeController.text),

                    customInfoTile(title: "Birth Place", value: personal.birthPlaceController.text),

                    customInfoTile(title: "About Me", value: personal.aboutMeController.text, maxLines: 2, isMultiline: true),

                    /// =========================================================
                    /// RELIGION & CASTE
                    /// =========================================================
                    const Text("Religion & Caste", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingOnly(top: 50, bottom: 20),

                    const SizedBox(height: 20),

                    customInfoTile(title: "Religion", value: religion.religion.value),

                    customInfoTile(title: "Caste", value: religion.caste.value),

                    customInfoTile(title: "Gothram", value: religion.gothram.value),

                    customInfoTile(title: "Star", value: religion.star.value),

                    customInfoTile(title: "Moonsign / Raasi", value: religion.raasi.value),

                    customInfoTile(title: "Padam", value: religion.padam.value),

                    customInfoTile(title: "Khuja Dhosham", value: religion.khujaDhosham.value),

                    /// =========================================================
                    /// CONTACT / ADDRESS DETAILS
                    /// =========================================================
                    const Text("Contact Details", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingOnly(top: 50, bottom: 20),

                    const SizedBox(height: 20),

                    customInfoTile(title: "Country", value: address.country.value),

                    customInfoTile(title: "State", value: address.state.value),

                    customInfoTile(title: "District", value: address.district.value),

                    customInfoTile(title: "City", value: address.city.value),

                    customInfoTile(title: "Address", value: address.addressController.text),

                    customInfoTile(title: "Alternate Phone Number", value: address.altPhoneController.text),

                    customInfoTile(title: "Alternate Email", value: address.altEmailController.text),

                    /// =========================================================
                    /// APPLICATION INFO
                    /// =========================================================
                    const Text("Application Info", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingOnly(top: 50, bottom: 20),

                    const SizedBox(height: 20),

                    customInfoTile(title: "Application Filling Person Name", value: appInfo.nameController.text),

                    customInfoTile(title: "Phone Number", value: appInfo.phoneController.text),

                    customInfoTile(title: "Source", value: appInfo.source.value),

                    customInfoTile(title: "Nearest Branch", value: appInfo.branch.value),

                    /// =========================================================
                    /// UPLOADS
                    /// =========================================================
                    const Text("Uploads", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingOnly(top: 50, bottom: 20),

                    const SizedBox(height: 20),

                    /// ID Proof (read only)
                    customInfoTile(title: "ID Proof", value: uploads.selectedId.value),

                    /// Upload profile picture
                    customUploadTile(
                      title: "Upload Profile Picture",
                      onTap: () {
                        // controller.pickProfileImage();
                      },
                    ),

                    /// Upload ID proof
                    customUploadTile(
                      title: "Upload Id Proof",
                      onTap: () {
                        // controller.pickIdImage();
                      },
                    ),

                    /// =========================================================
                    /// LIFE STYLE
                    /// =========================================================
                    const Text("Life Style", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingOnly(top: 50, bottom: 20),

                    const SizedBox(height: 20),

                    customInfoTile(title: "Do you Smoke ?", value: life.smoke.value),

                    customInfoTile(title: "Do you Drink ?", value: life.drink.value),

                    customInfoTile(title: "Hobbies", value: life.hobbies.value),

                    customInfoTile(title: "Interests", value: life.interests.value),

                    customInfoTile(title: "Favourite Music", value: life.music.value),

                    customInfoTile(title: "Sports", value: life.sports.value),

                    customInfoTile(title: "Fitness Activities", value: life.fitness.value),

                    customInfoTile(title: "Favourite Cuisine", value: life.cuisine.value),

                    customInfoTile(title: "Favourite Reads", value: life.reads.value),

                    customInfoTile(title: "Favourite Movies", value: life.movies.value),

                    customInfoTile(title: "Preferred Dress Style", value: life.dress.value),

                    customInfoTile(title: "Favourite Food", value: life.food.value),

                    customInfoTile(title: "Spoken Languages", value: life.language.value),

                    /// =========================================================
                    /// EDUCATION DETAILS
                    /// =========================================================
                    const Text("Education Details", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingOnly(top: 50, bottom: 20),

                    const SizedBox(height: 20),

                    customInfoTile(title: "Education", value: edu.education.value),

                    customInfoTile(title: "University", value: edu.university.value),

                    customInfoTile(title: "Institution Name", value: edu.institutionController.text),

                    customInfoTile(title: "About your Education Details", value: edu.educationDetailsController.text, maxLines: 2, isMultiline: true),

                    /// =========================================================
                    /// JOB DETAILS
                    /// =========================================================
                    const Text("Job Details", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingOnly(top: 50, bottom: 20),

                    const SizedBox(height: 20),

                    customInfoTile(title: "Employed Status", value: edu.employedStatus.value),

                    customInfoTile(title: "Profession", value: edu.profession.value),

                    customInfoTile(title: "Employed In", value: edu.employedIn.value),

                    customInfoTile(title: "Designation", value: edu.designation.value),

                    customInfoTile(title: "Company Name", value: edu.companyController.text),

                    customInfoTile(title: "Working Location", value: edu.workingLocation.value),

                    customInfoTile(title: "Select Country", value: edu.country.value),

                    customInfoTile(title: "Select State", value: edu.state.value),

                    customInfoTile(title: "Passport Number", value: edu.passportController.text),

                    customInfoTile(title: "Visa Type", value: edu.visaType.value),

                    customInfoTile(title: "Visa Valid From", value: edu.validFrom.text),

                    customInfoTile(title: "Visa Valid Till", value: edu.validTo.text),

                    customInfoTile(title: "Annual Income in Lakhs", value: edu.incomeController.text),

                    customInfoTile(title: "Previous Employer", value: edu.previousEmployerController.text),

                    customInfoTile(title: "Current Employer", value: edu.currentEmployerController.text),

                    customInfoTile(title: "Office Location Address", value: edu.officeAddressController.text, maxLines: 2, isMultiline: true),

                    customInfoTile(title: "Property Details", value: edu.propertyController.text, maxLines: 2, isMultiline: true),

                    customInfoTile(title: "Skills", value: edu.skills.value),

                    customInfoTile(title: "Property Details", value: edu.propertyController.text, maxLines: 2, isMultiline: true),

                    /// =========================================================
                    /// FAMILY DETAILS
                    /// =========================================================
                    const Text("Family Details", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingOnly(top: 50, bottom: 20),

                    const SizedBox(height: 20),

                    customInfoTile(title: "Family Status", value: family.familyStatus.value),

                    customInfoTile(title: "Family Type", value: family.familyType.value),

                    customInfoTile(title: "Permanent Address", value: family.permanentAddressController.text, maxLines: 2, isMultiline: true),

                    customInfoTile(title: "Present Address", value: family.presentAddressController.text, maxLines: 2, isMultiline: true),

                    customInfoTile(title: "Brothers", value: family.brothers.value),

                    customInfoTile(title: "Sisters", value: family.sisters.value),

                    customInfoTile(title: "Country", value: family.country.value),

                    customInfoTile(title: "State", value: family.state.value),

                    customInfoTile(title: "District", value: family.districtController.text),

                    customInfoTile(title: "City", value: family.city.value),

                    /// =========================================================
                    /// FATHER DETAILS
                    /// =========================================================
                    const Text("Father Details", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingOnly(top: 50, bottom: 20),

                    const SizedBox(height: 20),

                    customInfoTile(title: "Father Name", value: family.fatherNameController.text),

                    customInfoTile(title: "Father Status", value: family.fatherStatus.value),

                    customInfoTile(title: "Phone Number", value: family.fatherPhoneController.text),

                    customInfoTile(title: "Is Father Converted Caste", value: family.convertedCaste.value),

                    customInfoTile(title: "Father Health Condition", value: family.fatherHealth.value),

                    customInfoTile(title: "Father Working Sector", value: family.fatherSector.value),

                    customInfoTile(title: "Father Profession", value: family.fatherProfession.value),

                    customInfoTile(title: "Father Address", value: family.fatherAddressController.text, maxLines: 2, isMultiline: true),

                    customInfoTile(title: "Father Property Details", value: family.fatherPropertyController.text, maxLines: 2, isMultiline: true),

                    /// =========================================================
                    /// MOTHER DETAILS
                    /// =========================================================
                    const Text("Mother Details", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingOnly(top: 50, bottom: 20),

                    const SizedBox(height: 20),

                    customInfoTile(title: "Mother Name", value: family.motherNameController.text),

                    customInfoTile(title: "Mother Religion", value: family.motherReligion.value),

                    customInfoTile(title: "Caste", value: family.motherCaste.value),

                    customInfoTile(title: "Mother Status", value: family.motherStatus.value),

                    customInfoTile(title: "Phone Number", value: family.motherPhoneController.text),

                    customInfoTile(title: "Mother Maiden Name", value: family.motherMaidenController.text),

                    customInfoTile(title: "Is Mother Converted Caste", value: family.motherConverted.value),

                    customInfoTile(title: "Mother Health Condition", value: family.motherHealth.value),

                    customInfoTile(title: "Mother Profession", value: family.motherProfession.value),

                    customInfoTile(title: "Mother Property Details", value: family.motherPropertyController.text, maxLines: 2, isMultiline: true),

                    /// =========================================================
                    /// REFERENCE DETAILS
                    /// =========================================================
                    const Text("Reference Details", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingOnly(top: 50, bottom: 20),

                    const SizedBox(height: 20),

                    customInfoTile(title: "Full Name", value: family.referenceNameController.text),

                    customInfoTile(title: "Phone Number", value: family.referencePhoneController.text),

                    customInfoTile(title: "Relation", value: family.relation.value),

                    customInfoTile(title: "Address", value: family.referenceAddressController.text, maxLines: 2, isMultiline: true),

                    /// =========================================================
                    /// PARTNER PREFERENCE
                    /// =========================================================
                    const Text("Partner Preference", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600)).paddingOnly(top: 50, bottom: 20),

                    const SizedBox(height: 20),

                    customInfoTile(title: "Looking for", value: partner.lookingFor.value),

                    customInfoTile(title: "No caste Bar", value: partner.noCasteBar.value),

                    customInfoTile(title: "Age From", value: partner.ageFrom.value),

                    customInfoTile(title: "Age To", value: partner.ageTo.value),

                    customInfoTile(title: "Height From", value: partner.heightFrom.value),

                    customInfoTile(title: "Height To", value: partner.heightTo.value),

                    /// =========================================================
                    /// PARTNER PREFERENCE (CONTINUED)
                    /// =========================================================
                    customInfoTile(title: "Family Status", value: partner.familyStatus.value),

                    customInfoTile(title: "Looking for same Converted", value: partner.converted.value),

                    customInfoTile(title: "Kuja Dosham", value: partner.dosham.value),

                    customInfoTile(title: "Complexion", value: partner.complexion.value),

                    customInfoTile(title: "Smoke", value: partner.smoke.value),

                    customInfoTile(title: "Drink", value: partner.drink.value),

                    customInfoTile(title: "Education", value: partner.education.value),

                    customInfoTile(title: "Profession", value: partner.profession.value),

                    customInfoTile(title: "Working Location", value: partner.location.value),

                    customInfoTile(title: "Passport", value: partner.passport.value),

                    customInfoTile(title: "Annual Income in Lakhs", value: partner.incomeController.text),

                    const SizedBox(height: 40),
                    customButton(
                      text: "Next",
                      width: width * 0.9,
                      onTap: () {
                        Get.toNamed(Routes.homeScreen);
                      },
                    ).paddingOnly(left: 16, right: 16, bottom: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget customUploadTile({required String title, required VoidCallback onTap}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w400, color: Colors.black),
          ).paddingOnly(left: 3),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(colors: [Color(0xFF010088), Color(0xFF05BCFF)]),
              ),
              child: Text(
                "Choose File",
                style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w600, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
