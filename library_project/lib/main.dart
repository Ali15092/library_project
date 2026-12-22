import 'package:library_project/screens/home_screen.dart';
import 'package:library_project/screens/login_screen.dart';
import 'package:library_project/screens/tabs_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: TabsScreen());
  }
}
