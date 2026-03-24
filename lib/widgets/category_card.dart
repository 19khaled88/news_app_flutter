import 'package:flutter/widgets.dart';
import 'package:new_app/res/constants/styles.dart';
import 'package:new_app/res/constants/color.dart';
import 'package:velocity_x/velocity_x.dart';

class CategoryCard extends StatelessWidget {
  final String title;
  final Color? color;
  final Color? textColor;

  const CategoryCard({
    super.key,
    required this.title,
    this.color = AppColors.icon,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return VxBox(
          child: Text(
            title,
            style: AppStyles.regular(textColor,size: 12),
          ),
        )
        .color(color!)
        .padding(const EdgeInsets.symmetric(horizontal: 16, vertical: 6))
        .roundedSM
        .make();
  }
}
