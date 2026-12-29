import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:library_project/components/common.dart';
import 'package:library_project/l10n/app_strings.dart';
import 'package:library_project/provider/order_provider.dart';

class OrderDetails extends StatefulWidget {
  const OrderDetails({super.key, required this.orderId});
  final int orderId;

  @override
  State<OrderDetails> createState() => _OrderDetailsState();
}

class _OrderDetailsState extends State<OrderDetails> {
  String? _imagePath;
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    if (mounted) {
      await context.read<OrderProvider>().getOrderDetails(widget.orderId);
    }
  }

  Future<void> _pick() async {
    final file = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (file != null && mounted) setState(() => _imagePath = file.path);
  }

  Future<void> _pay() async {
    setState(() => _sending = true);
    final error = await context
        .read<OrderProvider>()
        .payOrder(widget.orderId, _imagePath!);
    if (!mounted) return;
    setState(() => _sending = false);
    showMessage(context, error ?? context.tr('receipt_sent'));
    if (error == null) {
      setState(() => _imagePath = null);
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OrderProvider>();
    final order = provider.order;
    return Scaffold(
      appBar: AppBar(
          title: Text('${context.tr('order')} #${widget.orderId}')),
      body: StatusView(
        status: provider.getOrderDetailsStatus,
        error: provider.detailsError,
        isEmpty: order == null,
        onRetry: _load,
        child: order == null
            ? const SizedBox()
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text('${context.tr('total')}: ${order.totalPrice}\$'),
                  Text(context.tr(order.isPaid ? 'paid' : 'unpaid')),
                  for (final book in order.books)
                    ListTile(
                      title: Text(book.name),
                      subtitle: Text(
                          '${book.author}\n${context.tr('return_date')}: ${book.returnDate ?? '-'}'),
                      trailing: Text('${book.price}\$'),
                    ),
                  if (!order.isPaid) ...[
                    OutlinedButton(
                        onPressed: _pick,
                        child: Text(context.tr('receipt'))),
                    if (_imagePath != null) ...[
                      Image.file(File(_imagePath!), height: 200),
                      FilledButton(
                        onPressed: _sending ? null : _pay,
                        child: Text(context.tr('send_receipt')),
                      ),
                    ],
                  ],
                ],
              ),
      ),
    );
  }
}
