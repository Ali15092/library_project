import 'package:library_project/constants/myWidgets.dart';
import 'package:material_ui/material_ui.dart';

class MyChoiceChip extends StatefulWidget {
  const new({super.key, required this.text, this.selected = false});
  final String text;
  final bool selected;

  @override
  State<MyChoiceChip> createState() => _MyChoiceChipState();
}

class _MyChoiceChipState extends State<MyChoiceChip> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 1, bottom: 1, left: 2, right: 2),
      child: ChoiceChip(
        disabledColor: Colors.amber,
        selectedColor: Color.fromARGB(255, 114, 159, 230),
        labelStyle: myTextStyle(),
        label: Text(widget.text, style: TextStyle(color: Colors.black)),
        selected: widget.selected,
      ),
    );
  }
}
