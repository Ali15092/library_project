import 'package:material_ui/material_ui.dart';

class MyWidgets {
  MyWidgets._();
  static EdgeInsets edges() {
    return const EdgeInsets.only(top: 45, right: 20, left: 20, bottom: 16);
  }
}

TextStyle myTextStyle() {
  return TextStyle(
    color: Colors.white,
    fontWeight: FontWeight(500),
    fontFamily: "Poppins",
  );
}
