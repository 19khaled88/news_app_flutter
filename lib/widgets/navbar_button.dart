import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:velocity_x/velocity_x.dart';

class NavbarButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final bool isActive;
  final VoidCallback onPressed;

  const NavbarButton({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.isActive,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: 56, // standard bottom bar height
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: isActive ? color.withOpacity(0.15) : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: isActive ? color : AppColors.icon,
                size: 22,
              ),
            ),
            4.heightBox,
            Text(
              title,
              style: AppStyles.regular(
                isActive ? color : AppColors.icon,
                size: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
