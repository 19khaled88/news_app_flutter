import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:new_app/modal/news_model.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:new_app/res/routes/route_name.dart';

class BookmarkController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // observable list of bookmarked news
  final RxList<NewsModel> bookmarkedList = <NewsModel>[].obs;
  final RxBool isLoading = true.obs;

  BookmarkController();

  final _obj = ''.obs;
  set obj(value) => _obj.value = value;
  String get obj => _obj.value;


  void fetchUserBookmarks() {
    final User? user = _auth.currentUser;

    if (user == null) {
      isLoading.value = false;
      return;
    }

    debugPrint('User Id: $user');
    _db
        .collection('news_post')
        .where('bookmarkedBy', isEqualTo: user.uid)
        .snapshots()
        .listen((snapshot) {
          isLoading.value = true;
          bookmarkedList.value = snapshot.docs.map((doc) {
            return NewsModel.fromFirestore(
              doc.data(),
              doc.id,
            );
          }).toList();
          isLoading.value = false;
        });
  }

  void navigateToNewsDetails(String id) {
    Get.toNamed(RouteName.newsDetails, arguments: id);
  }
}
