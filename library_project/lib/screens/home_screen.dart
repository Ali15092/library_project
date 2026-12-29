import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:library_project/components/book_component.dart';
import 'package:library_project/components/common.dart';
import 'package:library_project/l10n/app_strings.dart';
import 'package:library_project/provider/book_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';
  String? _category; // القيمة null تعني الكل

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<BookProvider>().getAllBooks();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BookProvider>();
    final categories = provider.allBooks.map((b) => b.category).toSet();
    final q = _query.toLowerCase();
    final books = provider.allBooks
        .where(
          (b) =>
              (_category == null || b.category == _category) &&
              (b.name.toLowerCase().contains(q) ||
                  b.author.toLowerCase().contains(q)),
        )
        .toList();

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              hintText: context.tr('search'),
              isDense: true,
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onChanged: (v) => setState(() => _query = v.trim()),
          ),
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final c in <String?>[null, ...categories])
                  Padding(
                    padding: const EdgeInsets.all(4),
                    child: ChoiceChip(
                      label: Text(c ?? context.tr('all')),
                      selected: _category == c,
                      onSelected: (_) => setState(() => _category = c),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: StatusView(
              status: provider.allBookStatus,
              error: provider.allBooksError,
              isEmpty: books.isEmpty,
              onRetry: provider.getAllBooks,
              child: RefreshIndicator(
                onRefresh: provider.getAllBooks,
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                  ),
                  itemCount: books.length,
                  itemBuilder: (_, i) => BookComponent(book: books[i]),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
