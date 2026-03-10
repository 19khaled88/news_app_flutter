import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:new_app/res/constants/constants.dart';


class CategoryController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Reactive list for categories
  var categories = <Map<String, dynamic>>[].obs;
  var isLoading = true.obs; 

  

  @override 
  void onInit(){
    super.onInit();
    fetchCategories();
  } 

  void fetchCategories()async{
    try{
      isLoading.value = true;
      //fetching from the 'categories' collection 
      QuerySnapshot querySnapshot = await _firestore.collection('categories').get();

      categories.value = querySnapshot.docs.map((doc){
        return{
          'id':doc.id,
          ...doc.data() as Map<String, dynamic>, 
        };
      }).toList();
    }catch(e){
      Get.snackbar("Error", 'Failed to load categories: $e');
    }finally{
      isLoading(false);
    }
  }



  CategoryController();

  PageController? pageController;

  final _obj = ''.obs;
  set obj(value) => _obj.value = value;
  String get obj => _obj.value;
}
