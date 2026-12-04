import 'package:library_project/constants/myWidgets.dart';
import 'package:material_ui/material_ui.dart';

class MyChoiceChip extends StatelessWidget {
  new({super.key, required this.text, this.selected = false});
  final String text;
  bool selected;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 1, bottom: 1, left: 2, right: 2),
      child: ChoiceChip(
        selectedColor: Color.fromARGB(255, 114, 159, 230),
        labelStyle:myTextStyle(),
        label: Text(text),
        selected: selected,
      ),
    );
  }
}

