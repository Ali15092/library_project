import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:library_project/components/common.dart';
import 'package:library_project/l10n/app_strings.dart';
import 'package:library_project/provider/cart_provider.dart';
import 'package:library_project/provider/order_provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool _sending = false;
  String? _receiptPath;

  Future<void> _pickReceipt() async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (file != null && mounted) setState(() => _receiptPath = file.path);
  }

  Future<void> _pickDate() async {
    final cart = context.read<CartProvider>();
    final today = DateUtils.dateOnly(DateTime.now());
    final first = DateUtils.addDaysToDate(today, 1);
    final current = cart.returnDate;
    final date = await showDatePicker(
      context: context,
      // إذا كان التاريخ المحفوظ قد انقضى نستخدم القيمة الافتراضية
      initialDate: current != null && !current.isBefore(first)
          ? current
          : DateUtils.addDaysToDate(today, 14),
      firstDate: first,
      lastDate: DateUtils.addDaysToDate(today, 30),
    );
    if (date != null) cart.setDate(date);
  }

  Future<void> _send() async {
    final cart = context.read<CartProvider>();
    setState(() => _sending = true);
    final result = await context.read<OrderProvider>().checkout(
      cart.items,
      _receiptPath!,
    );
    // إذا أُنشئ الطلب نفرغ السلة حتى لا يتكرر
    if (result.created) cart.clear();
    if (!mounted) return;
    setState(() {
      _sending = false;
      if (result.created) _receiptPath = null;
    });
    final message = !result.created
        ? result.error!
        : context.tr(result.error == null ? 'sent' : 'pay_later');
    showMessage(context, message);
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final books = cart.books.values.toList();
    final date = cart.returnDate;
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('cart'))),
      body: books.isEmpty
          ? Center(child: Text(context.tr('empty')))
          : ListView(
              children: [
                for (final book in books)
                  Card(
                    child: ListTile(
                      title: Text(book.name),
                      subtitle: Text(book.author),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: _sending ? null : () => cart.remove(book.id),
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 12,
                    children: [
                      OutlinedButton.icon(
                        icon: const Icon(Icons.calendar_today),
                        label: Text(
                          date == null
                              ? context.tr('return_date')
                              : '${context.tr('return_date')}: ${date.toString().split(' ').first}',
                        ),
                        onPressed: _sending ? null : _pickDate,
                      ),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.receipt_long),
                        label: Text(context.tr('receipt')),
                        onPressed: _sending ? null : _pickReceipt,
                      ),
                      if (_receiptPath != null)
                        Image.file(File(_receiptPath!), height: 200),
                      // لا يُرسل الطلب قبل اختيار التاريخ والفاتورة
                      FilledButton(
                        onPressed:
                            _sending || _receiptPath == null || date == null
                            ? null
                            : _send,
                        child: _sending
                            ? const CircularProgressIndicator()
                            : Text(context.tr('send_order')),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
