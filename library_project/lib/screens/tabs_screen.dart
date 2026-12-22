import 'package:flutter/widgets.dart';
import 'package:library_project/constants/styles.dart';
import 'package:library_project/screens/favorite_screens.dart';
import 'package:library_project/screens/home_screen.dart';
import 'package:library_project/screens/orders_screen.dart';
import 'package:material_ui/material_ui.dart';

class TabsScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int selectedScreenIndex = 0;
  final List<Widget> screens = [
    HomeScreen(),
    FavoriteScreens(),
    OrdersScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("salam library"),
        backgroundColor: Styles.scaffoldColor,
      ),
      body: screens[selectedScreenIndex],
      bottomNavigationBar: SizedBox(
        child: BottomNavigationBar(
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.white,
          onTap: (int index) => setState(() {
            selectedScreenIndex = index;
          }),
          currentIndex: selectedScreenIndex,
          backgroundColor: const Color.fromARGB(255, 30, 93, 160),
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: 'store',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'favorite',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.list), label: 'my orders'),
          ],
        ),
      ),
    );
  }
}
