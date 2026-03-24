import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_app/controller/rate_app_controller.dart';

class RateAppPage extends GetView<RateAppController> {
  const RateAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Rate Our App'),
        centerTitle: true,
        elevation: 0,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.start_rounded, size: 100, color: Colors.amber),
              const SizedBox(height: 20),
              Text(
                'Enjoy WNews',
                style: Get.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Your feedback helps us improve and provide a better experience for everyone.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 40),

              // start rating now
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return IconButton(
                      onPressed: () => controller.setRating(index + 1),
                      icon: Icon(
                        index < controller.rating.value
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        size: 45,
                        color: Colors.amber,
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 40),

              // submit button
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: () => {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    "Submit Review",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),

              TextButton(
                onPressed: () => Get.back(),
                child: const Text(
                  "Not now, maybe later",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
