import 'package:new_app/res/constants/constants.dart';

class AppStyles {
  static TextStyle regular(
      Color? color, 
      {
        String? fontFamily = AppFonts.regular, 
        double? size = 14.0, 
        FontWeight? fontWeight = FontWeight.normal
      }
    ){
    return TextStyle(
      color: color,
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: fontWeight,
    );
  }

 static TextStyle semibold(
      Color? color, {

        String? fontFamily = AppFonts.semibold, 
        double? size = 14.0, 
        FontWeight? fontWeight = FontWeight.normal
      }
    ){
    return TextStyle(
      color: color,
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: fontWeight,
    );
  }

 static TextStyle bold(
      Color? color, {

        String? fontFamily = AppFonts.bold, 
        double? size = 14.0, 
        FontWeight? fontWeight = FontWeight.normal
      }
    ){
    return TextStyle(
      color: color,
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: fontWeight,
    );
  }
}