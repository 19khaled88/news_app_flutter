import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class CloudinaryService {
  final String cloudName = 'be-fresh-ltd';
  final String uploadPreset = 'news_app';

  Future<String?> uploadImage(File file) async {
    try {
      final url = Uri.parse(
        "https://api.cloudinary.com/v1_1/$cloudName/image/upload",
      );

      final request = http.MultipartRequest("POST", url)
        ..fields['upload_preset'] = uploadPreset
        ..fields['folder'] =
            'categories' // Organizes images into a 'categories' folder in cloudinary
        ..files.add(await http.MultipartFile.fromPath('file', file.path));

      final response = await request.send();

      final responseData = await response.stream.toBytes();
      final responseString = String.fromCharCodes(responseData);
      final jsonResponse = jsonDecode(responseString);
      
      if (response.statusCode == 200) {
        return jsonResponse['secure_url'];
      } else {
        print("Cloudinary Error: ${jsonResponse['error']['message']}");
        return null;
      }
    } catch (e) {
      print("Connection Error : $e");
      return null;
    }
  }
}
