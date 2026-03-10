import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_app/controller/authentication_controller.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/routes/route_name.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class NewsDetailsController extends GetxController {
  final authController = Get.find<AuthenticationController>();

  final scrollController = ScrollController();
  final showAppBarIcons = true.obs;

  // Observable variable to hold news data
  final RxMap<String, dynamic> newsData = <String, dynamic>{}.obs;

  var isLoading = true.obs;

  // observables for UI state
  var isBookmarked = false.obs;
  var isFavorite = false.obs;

  String get contentPart1 {
    String text = newsData['details'] ?? 'No Content available';
    if (text.length < 100) return text; // don't split short text

    int middle = text.length ~/ 2;
    // find the first space after the middle to avoid cutting a word
    int splitIndex = text.indexOf(' ', middle);

    return splitIndex != -1 ? text.substring(0, splitIndex) : text;
  }

  String get contentPart2 {
    String text = newsData['details'] ?? '';
    if (text.length < 100) return "";

    int middle = text.length ~/ 2;
    int splitIndex = text.indexOf(' ', middle);

    return splitIndex != -1 ? text.substring(splitIndex).trim() : "";
  }

  // declare it as late
  late YoutubePlayerController ytController;

  NewsDetailsController();

  @override
  void onInit() {
    super.onInit();

    // 1. Get arguments from Get.toNamed()
    if (Get.arguments != null) {
      newsData.value = Get.arguments;
      isLoading.value = false;
    }

    // 2. Initialize it here where newsData is available
    String videoUrl = newsData['videoLink']?.toString() ?? '';
    String videoId = YoutubePlayer.convertUrlToId(videoUrl) ?? '';

    ytController = YoutubePlayerController(
      initialVideoId: videoId,
      flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
    );

    scrollController.addListener(() {
      if (scrollController.offset > 70) {
        showAppBarIcons.value = false;
      } else {
        showAppBarIcons.value = true;
      }
    });
  }

  final _obj = ''.obs;
  set obj(String value) => _obj.value = value;
  String get obj => _obj.value;

  void handleProtectionAction(String type, String docId) {
    if (_isUserLoggedIn()) {
      // User is logged in, execute the action
      switch (type) {
        case 'favorite':
          toggleFavorite(docId);
          break;
        case 'bookmark':
          toggleBookmark(docId);
          break;
        default:
          debugPrint('Unknown action type: $type');
      }
    } else {
      _showLoginPrompt(type);
    }
  }

  // generic guard method
  bool _isUserLoggedIn() {
    return authController.user.value != null;
  }

  Future<void> toggleBookmark(String docId) async {
    if (_isUserLoggedIn()) {
      isBookmarked.value = !isBookmarked.value;
      String message = isBookmarked.value
          ? 'News Bookmarked'
          : "Bookmark Removed";
      _showActionSnackbar("Bookmarks", message, Colors.blueAccent);

      // add your firebase/database logic here;
    }
  }

  Future<void> toggleFavorite(String docId) async {
    if (docId.isEmpty) {
      _showActionSnackbar("Error", "Wrong with document ID", Colors.red);
      return;
    }

    if (_isUserLoggedIn()) {
      // 1. Toggle once at the start
      isFavorite.toggle(); // GetX toggle for UI

      try {
        // 2. update firestore
        await FirebaseFirestore.instance.collection('news_post').doc(docId).set(
          {'likesCount': FieldValue.increment(isFavorite.value ? 1 : -1)},
          SetOptions(merge: true),
        );

        // 3. Prepare message based on the NEW value
        String message = isFavorite.value
            ? 'Added to Favorites'
            : 'Removed from Favorites';

        _showActionSnackbar("Favorite", message, Colors.blueAccent);
      } catch (e) {
        debugPrint('Error Reason: $e');
        // 4. Error handling: revert UI if firebase fails
        isFavorite.toggle();
        _showActionSnackbar("Error", "Failed to update favorite", Colors.red);
      }

      // isFavorite.value = !isFavorite.value;

      // Add your Firebase/Database logic here
    }
  }

  void _showActionSnackbar(String title, String message, Color color) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.only(bottom: 15, left: 10, right: 10),
      duration: const Duration(seconds: 2),
      backgroundColor: color,
      colorText: Colors.white,
    );
  }

  void _showLoginPrompt(String type) {
    Get.snackbar(
      "Login Required",
      "Please login to $type this news.",
      mainButton: TextButton(
        onPressed: () => Get.toNamed(RouteName.login),
        child: const Text("Login", style: TextStyle(color: Colors.amber)),
      ),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.only(bottom: 15, left: 10, right: 10),
      duration: const Duration(seconds: 2),
      backgroundColor: Colors.black87,
      colorText: Colors.white,
    );
  }

  void showCommentSheet() {
    if (_isUserLoggedIn()) {
      Get.bottomSheet(
        _buildCommentBox(),
        backgroundColor: Colors.white,
        elevation: 10,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),

        // enterAnimationStyle: AnimationStyle(
        //   curve: Curves.easeOutBack,
        //   duration: const Duration(milliseconds: 500),
        // ),
      );
    }
  }

  Widget _buildCommentBox() {
    return Container(
      padding: const EdgeInsets.all(20),
      height: 400, // Adjust height as needed
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          20.heightBox,
          "Comments".text.xl2.semiBold.make(),
          const Divider(),
          // Add your TextField and Comment List here
          Expanded(
            child: "No comments yet. be the first!".text.gray400.makeCentered(),
          ),
          _buildCommentInput(),
        ],
      ),
    );
  }

  Widget _buildCommentInput() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: "Write a comment...",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 20),
            ),
          ),
        ),
        10.widthBox,
        CircleAvatar(
          backgroundColor: AppColors.primaryButton,
          child: const Icon(Icons.send, color: Colors.white, size: 20),
        ).onTap(() => print("Comment Sent")),
      ],
    ).pOnly(bottom: MediaQuery.of(Get.context!).viewInsets.bottom);
  }

  void navigateBackFromNewsDetails() {
    Get.back();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
