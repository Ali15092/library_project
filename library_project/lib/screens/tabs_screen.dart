import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:library_project/components/common.dart';
import 'package:library_project/l10n/app_strings.dart';
import 'package:library_project/provider/authonticating_provider.dart';
import 'package:library_project/provider/cart_provider.dart';
import 'package:library_project/provider/favorite_provider.dart';
import 'package:library_project/screens/cart_screen.dart';
import 'package:library_project/screens/favorite_screens.dart';
import 'package:library_project/screens/home_screen.dart';
import 'package:library_project/screens/login_screen.dart';
import 'package:library_project/screens/orders_screen.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    // نحمّل المفضلة مبكراً لتعرف صفحة الكتاب ما بداخلها
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<FavoriteProvider>().getFavorites();
    });
  }

  Future<void> _logout() async {
    final auth = context.read<AuthProvider>();
    final cart = context.read<CartProvider>();
    final navigator = Navigator.of(context);
    await auth.logout();
    // نحذف الرمز حتى لو تعذر الوصول إلى الخادم
    await const FlutterSecureStorage().delete(key: 'token');
    cart.clear();
    navigator.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final count = context.watch<CartProvider>().books.length;
    const screens = [HomeScreen(), FavoriteScreens(), OrdersScreen()];
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('app')),
        actions: [
          IconButton(
            tooltip: context.tr('cart'),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            ),
            icon: Badge(
              isLabelVisible: count > 0,
              label: Text('$count'),
              child: const Icon(Icons.shopping_bag),
            ),
          ),
          const LanguageButton(),
          IconButton(
            tooltip: context.tr('logout'),
            onPressed: _logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: screens[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.store, color: Colors.brown),
            label: context.tr('store'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.favorite, color: Colors.red),
            label: context.tr('favorites'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.list),
            label: context.tr('orders'),
          ),
        ],
      ),
    );
  }
}
