import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_app/controller/privacy_policy_controller.dart';

class PrivacyPolicyPage extends GetView<PrivacyPolicyController> {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Privacy Policy'), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const Divider(height: 40),
            _buildSection(
              "1. Information We Collect",
              "We collect information to provide better services to all our users. This includes:\n\n"
                  "• Personal information (Email, Name) via Google Sign-In.\n"
                  "• Usage data (how you interact with the app).\n"
                  "• Device information (Model, OS version).",
            ),
            _buildSection(
              "2. How We Use Information",
              "We use the information we collect to maintain, protect and improve our services, and to develop new ones.",
            ),
            _buildSection(
              "3. Data Security",
              "We work hard to protect our users from unauthorized access to or unauthorized alteration, disclosure or destruction of information we hold.",
            ),
            _buildSection(
              "4. Third-Party Services",
              "Our app may use third-party services like Firebase and Google Analytics that collect information used to identify you.",
            ),
            const SizedBox(height: 30),
            _buildFooter(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Privacy Policy",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Obx(
          () => Text(
            "Last updated: ${controller.lastUpdated.value}",
            style: const TextStyle(color: Colors.grey),
          ),
        ),
      ],
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: const TextStyle(
              fontSize: 15,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Text(
        "If you have any questions about this Privacy Policy, you can contact us at support@newapp.com",
        textAlign: TextAlign.center,
        style: TextStyle(fontStyle: FontStyle.italic),
      ),
    );
  }
}
