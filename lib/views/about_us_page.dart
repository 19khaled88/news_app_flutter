import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_app/controller/about_us_controller.dart';

class AboutUsPage extends GetView<AboutUsController> {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Us'), centerTitle: true),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 40),
            _buildLogoSection(),
            const SizedBox(height: 30),
            _buildMissionSection(),
            const SizedBox(height: 20),
            _buildInfoList(),
            const SizedBox(height: 40),
            _buildSocialLinks(),
            const SizedBox(height: 20),
            Obx(
              () => Text(
                "Version ${controller.appVersion.value} (${controller.buildNumber.value})",
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoSection() {
    return Column(
      children: [
        // Replace with your actual app icon
        Container(
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            color: Colors.blueAccent.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(
            Icons.auto_awesome,
            size: 60,
            color: Colors.blueAccent,
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          "WNews",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const Text(
          "Stay Informed, Stay Ahead",
          style: TextStyle(color: Colors.grey, letterSpacing: 1.2),
        ),
      ],
    );
  }

  Widget _buildMissionSection() {
    return Container(
      padding: const EdgeInsets.all(25),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Our Mission",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            "We aim to provide a seamless news experience using cutting-edge mobile technology. Our goal is to bridge the gap between complex data and the end user through intuitive design and real-time updates.",
            style: TextStyle(color: Colors.black87, height: 1.5, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoList() {
    return Column(
      children: [
        _infoTile(
          Icons.language,
          "Official Website",
          "www.wnews.com",
          controller.launchWebsite,
        ),
        _infoTile(
          Icons.verified_user_outlined,
          "Developer",
          "Full-Stack Architecture Team",
          null,
        ),
        _infoTile(
          Icons.location_on_outlined,
          "Headquarters",
          "Chattogram, Bangladesh",
          null,
        ),
      ],
    );
  }

  Widget _infoTile(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback? onTap,
  ) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      onTap: onTap,
    );
  }

  Widget _buildSocialLinks() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _socialIcon(Icons.facebook, "Facebook"),
        const SizedBox(width: 20),
        _socialIcon(Icons.camera_alt_outlined, "Instagram"),
        const SizedBox(width: 20),
        _socialIcon(Icons.link, "LinkedIn"),
      ],
    );
  }

  Widget _socialIcon(IconData icon, String platform) {
    return InkWell(
      onTap: () => controller.launchSocial(platform),
      child: CircleAvatar(
        radius: 25,
        backgroundColor: Colors.blueAccent.withOpacity(0.1),
        child: Icon(icon, color: Colors.blueAccent),
      ),
    );
  }
}
