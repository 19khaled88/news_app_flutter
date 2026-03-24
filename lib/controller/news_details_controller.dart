import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_app/controller/authentication_controller.dart';
import 'package:new_app/controller/home_controller.dart';
import 'package:new_app/modal/comment_model.dart';
import 'package:new_app/modal/news_model.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/routes/route_name.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class NewsDetailsController extends GetxController {
  TextEditingController commentTextController = TextEditingController();

  // Find the existing homeController
  final HomeController homeController = Get.find<HomeController>();

  final authController = Get.find<AuthenticationController>();

  final scrollController = ScrollController();
  final showAppBarIcons = true.obs;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Observable variable to hold news data
  final RxMap<String, dynamic> newsData = <String, dynamic>{}.obs;

  RxList<CommentModel> comments = <CommentModel>[].obs;

  final RxString replyingToCommentId = ''.obs;
  final RxString replayingToUserName = ''.obs;

  RxString currentUserImage = ''.obs;

  var showComments = false.obs;

  void openComments() => showComments.value = true;
  void closeComments() => showComments.value = false;

  var isLoading = true.obs;

  var repliesMap = <String, RxList<CommentModel>>{}.obs;
  var expandedThreads = <String, bool>{}.obs;

  // observables for UI state
  var isBookmarked = false.obs;
  var isFavorite = false.obs;
  var likesCount = 0.obs;

  var relatedNews = <NewsModel>[].obs;


  String get currentUserId => _auth.currentUser?.uid ?? '';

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

    // 1. handle ths String ID passed from Get.arguments
    if (Get.arguments != null && Get.arguments is String) {
      String docId = Get.arguments;
      fetchNewsDetailsById(docId);
    } else {
      isLoading.value = false;
      debugPrint('No ID provided to details page');
    }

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

  void toggleReplies(String commentId) async{
    if(expandedThreads[commentId] == true){
      expandedThreads[commentId] = false;
    } else {
      if(!repliesMap.containsKey(commentId)){
        await fetchReplies(commentId);
      }
      expandedThreads[commentId] = true;
    }
  }

  // generic guard method
  bool _isUserLoggedIn() {
    return authController.user.value != null;
  }

  Future<void> loadCurrentUser() async {
    final userId = currentUserId;

    final doc = await _firestore.collection('users').doc(userId).get();

    if (doc.exists) {
      currentUserImage = doc['photoUrl'];
    }
  }

  Future<void> toggleBookmark(String docId) async {
    if (docId.isEmpty) {
      _showActionSnackbar("Error", "Missing document ID", Colors.red);
    }
    if (_isUserLoggedIn()) {
      // Get current user ID
      String uid = FirebaseAuth.instance.currentUser!.uid;

      // 1. Toggle once at the start
      isBookmarked.toggle(); // GetX toggle for UI

      try {
        // 2. update firestore
        await FirebaseFirestore.instance.collection('news_post').doc(docId).set(
          {
            'bookmarkedBy': isBookmarked.value
                ? FieldValue.arrayUnion([uid]) // Add UID to array
                : FieldValue.arrayRemove([uid]), // Remove UID from array
          },
          SetOptions(merge: true),
        );

        // 3. Prepare message based on the NEW value
        String message = isBookmarked.value
            ? 'News Bookmarked'
            : 'Bookmark Removed';

        _showActionSnackbar("Bookmarks", message, Colors.blueAccent);
      } catch (e) {
        isBookmarked.toggle();
        _showActionSnackbar("Error", "Failed to update bookmark", Colors.red);
      }
    }
  }

  Future<void> toggleFavorite(String docId) async {
    if (docId.isEmpty) {
      _showActionSnackbar("Error", "Missing document ID", Colors.red);
      return;
    }

    if (_isUserLoggedIn()) {
      // Get current user ID
      String uid = FirebaseAuth.instance.currentUser!.uid;

      // 1. Toggle once at the start
      isFavorite.toggle(); // GetX toggle for UI

      try {
        // 2. update firestore
        await FirebaseFirestore.instance.collection('news_post').doc(docId).set(
          {
            'likesCount': FieldValue.increment(isFavorite.value ? 1 : -1),
            'likedBy': isFavorite.value
                ? FieldValue.arrayUnion([uid]) // Add UID to array
                : FieldValue.arrayRemove([uid]), // Remove UID from array
          },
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

  Future<void> fetchNewsDetailsById(String docId) async {
    try {
      isLoading.value = true;

      DocumentSnapshot doc = await _firestore
          .collection('news_post')
          .doc(docId)
          .get();

      if (doc.exists) {
        // Now newsData gets the map it's looking for!
        newsData.value = doc.data() as Map<String, dynamic>;

        // add the ID into the map manually so other functions can use it
        newsData['id'] = doc.id;

        // initialize status for likes/ bookmarks
        _checkInitialStatus(newsData);

        // Critical: Trigger the filtering only AFTER newsData is filled
        getRelatedNews();

        // initialize video player now that we have the url
        _initYoutubePlayer();
      }
    } catch (e) {
      debugPrint('Error loading news: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchComments(String postId) async {
    try {
      final snapshot = await _firestore
          .collection('comment')
          .where('postId', isEqualTo: postId)
          .where('parentId', isNull: true)
          .orderBy('createdAt', descending: true)
          .get();

      comments.value = snapshot.docs
          .map((doc) => CommentModel.fromMap(doc.id, doc.data()))
          .toList();
    } catch (e) {
      print('Firestore error :$e');
    }
  }

  // load replies for a comment
  Future<void> fetchReplies(String id) async {

    if(id.isEmpty){
      return;
    }

    if (repliesMap.containsKey(id) && repliesMap[id]!.isNotEmpty) {
      return;
    }
    
    try {
      final snapshot = await _firestore
          .collection('comment')
          .where('parentId', isEqualTo: id)
          .orderBy('createdAt', descending: false)
          .get();

      if (snapshot.docs.isNotEmpty) {
        print('First reply content :${snapshot.docs.first.data()['comment']}');
      }

      // 1. Map the document to the CommentModel
      List<CommentModel> fetchedReplies = snapshot.docs
          .map((doc) => CommentModel.fromMap(doc.id, doc.data()))
          .toList();

      // 2. update the map reactively
      repliesMap[id] = fetchedReplies.obs;
      
    } catch (e) {
      print('Error in fetchReplies: $e');
    }
  }

  // add new comment
  Future<void> addComment({
    required String postId,
    required String userId,
    required String comment,
    String? parentId,
  }) async {
    // 1. fetch user's name and photo from 'users' collection
    final userDoc = await _firestore.collection('users').doc(userId).get();

    if (!userDoc.exists) {
      return;
    }

    final userData = userDoc.data()!;
    final String userName = userData['name'] ?? 'Anonymous';
    final String userImageUrl = userData['photoUrl'] ?? '';

    final docRef = _firestore.collection('comment').doc();

    final newComment = CommentModel(
      id: docRef.id,
      postId: postId,
      userId: userId,
      userName: userName,
      userImageUrl: userImageUrl,
      comment: comment,
      parentId: parentId,
      hasChildren: false,
      createdAt: DateTime.now(),
    );

    await docRef.set(newComment.toMap()); // saves it to firestore;

    /// if it's a reply -> update parent
    if (parentId != null && parentId.isNotEmpty) {
      await _firestore.collection('comment').doc(parentId).update({
        'hasChildren': true,
      });
    }

    /// refresh top-level comments
    fetchComments(postId);
  }

  void setReply(String commentId, String userName) {
    replyingToCommentId.value = commentId;
    replayingToUserName.value = userName;
  }

  void clearReply() {
    replyingToCommentId.value = '';
    replayingToUserName.value = '';
  }

  // Call this when your page opens with the news data
  void _checkInitialStatus(Map<String, dynamic> newsData) {
    likesCount.value = newsData['likesCount'] ?? 0;

    String? currentUid = _auth.currentUser?.uid;
    List likedBy = newsData['likedBy'] ?? [];
    isFavorite.value = likedBy.contains(currentUid);

    List bookmarkedBy = newsData['bookmarkedBy'] ?? [];
    isBookmarked.value = bookmarkedBy.contains(currentUid);
  }

  void _initYoutubePlayer() {
    //  Initialize it here where newsData is available
    String videoUrl = newsData['videoLink']?.toString() ?? '';
    String videoId = YoutubePlayer.convertUrlToId(videoUrl) ?? '';

    ytController = YoutubePlayerController(
      initialVideoId: videoId,
      flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
    );
  }

  // If you want to fetch FRESH data from Firestore instead of relying on passed data:
  void fetchFreshLikeData(String docId) async {
    try {
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('news_post')
          .doc(docId)
          .get();

      if (doc.exists) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        likesCount.value = data['likesCount'] ?? 0;

        List likedBy = data['likedBy'] ?? [];
        isFavorite.value = likedBy.contains(_auth.currentUser?.uid);
      }
    } catch (e) {
      debugPrint("Error fetching like status: $e");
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

  void navigateToNewsDetails(String id) {
    Get.offNamed(
      RouteName.newsDetails,
      arguments: id,
      preventDuplicates: false,
    );
  }

  void getRelatedNews() {
    String currentCategory = newsData['category'] ?? "";
    String currentId = newsData['id'] ?? "";

    // filter: match category and exclude current id
    relatedNews.value = homeController.newsList.where((news) {
      return news.category == currentCategory && news.id != currentId;
    }).toList();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
