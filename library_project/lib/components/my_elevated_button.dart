import 'package:library_project/constants/myWidgets.dart';
import 'package:material_ui/material_ui.dart';

class MyElevatedButton extends StatelessWidget {
  const new({
    super.key,
    this.color,
    required this.text,
    this.ontap,
    this.textColor = Colors.white,
  });
  final Color? color;
  final Color? textColor;
  final String text;
  final VoidCallback? ontap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: ontap,
      style: ElevatedButton.styleFrom(
        foregroundColor: textColor,
        backgroundColor: color,
        minimumSize: Size(double.infinity, 50),
      ),
      child: Text(text, style: myTextStyle()),
    );
  }
}

