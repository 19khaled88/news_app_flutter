import 'package:new_app/res/constants/color.dart';
import 'package:new_app/res/constants/constants.dart';
import 'package:velocity_x/velocity_x.dart';

class ProfileButtons extends StatefulWidget {
  final String title;
  final IconData icon;
  final Color color;
  final Function()? onTap;
  final bool? isSwitch;
  final Function(bool)? onChange;
  final bool? switchValue;
  const ProfileButtons({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    this.onTap,
    this.isSwitch = false,
    this.onChange,
    this.switchValue = false,
  });

  @override
  State<ProfileButtons> createState() => _ProfileButtonsState();
}

class _ProfileButtonsState extends State<ProfileButtons> {
  var switchValue = false;

  void changeSwitchValue(value) {
    setState(() {
      switchValue = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: widget.onTap,
      leading: VxBox(
        child: Icon(widget.icon, color: Colors.white),
      ).color(widget.color).p4.roundedSM.make(),
      title: Text(widget.title, style: AppStyles.regular(AppColors.black)),
      trailing: widget.isSwitch == false
          ? const Icon(Icons.arrow_forward_ios, size: 14)
          : Switch(
              activeThumbColor: AppColors.primaryButton,
              value: switchValue,
              onChanged: (value) {
                changeSwitchValue(value);
              },
            ),
    );
  }
}
