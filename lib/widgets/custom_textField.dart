import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:velocity_x/velocity_x.dart';

class CustomTextField extends StatefulWidget {
  final String hint;
  final String? label;
  final bool? isPassword;
  final TextEditingController? controller;

  const CustomTextField({
    super.key,
    required this.hint,
    this.label,
    this.isPassword = false,
    this.controller
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  var showPassword = false;

  void makePasswordVisible() {
    setState(() {
      showPassword = !showPassword;
    });
  }

  @override
  Widget build(BuildContext context) {

    return TextFormField(
      controller: widget.controller,
      obscureText: showPassword,
      decoration: InputDecoration(
        suffixIcon: widget.isPassword == false
            ? null
            : Icon(showPassword == true ? Icons.lock_open : Icons.lock).onTap((){
              makePasswordVisible();
            }),
        hintText: widget.hint,
        hintStyle: AppStyles.regular(AppColors.primaryButton),
        labelText: widget.label,
        labelStyle: AppStyles.semibold(AppColors.primaryText),
      ),
    );
  }
}
