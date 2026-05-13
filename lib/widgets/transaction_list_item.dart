import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/transaction_model.dart';
import '../providers/transaction_provider.dart';
import '../utils/currency_formatter.dart';

class TransactionListItem extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionListItem({
    super.key,
    required this.transaction,
  });

  static const Map<String, IconData> _categoryIcons = {
    'Makan': Icons.restaurant,
    'Transport': Icons.directions_car,
    'Belanja': Icons.shopping_cart,
    'Tagihan': Icons.receipt_long,
    'Lain-lain': Icons.category,
  };

  static const Map<String, Color> _categoryColors = {
    'Makan': Color(0xFFFF9800),
    'Transport': Color(0xFF2196F3),
    'Belanja': Color(0xFF4CAF50),
    'Tagihan': Color(0xFFE91E63),
    'Lain-lain': Color(0xFF9E9E9E),
  };

  @override
  Widget build(BuildContext context) {
    final icon = _categoryIcons[transaction.category] ?? Icons.category;
    final color =
        _categoryColors[transaction.category] ?? const Color(0xFF9E9E9E);

    return Dismissible(
      key: Key(transaction.id),
      direction: DismissDirection.endToStart,
      background: _buildDismissBackground(),
      onDismissed: (_) => _onDismissed(context),
      child: _buildItemContent(icon, color),
    );
  }

  Widget _buildDismissBackground() {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20),
      decoration: BoxDecoration(
        color: const Color(0xFFE53935),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.delete_outline, color: Colors.white, size: 24),
          SizedBox(height: 4),
          Text(
            'Hapus',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  void _onDismissed(BuildContext context) {
    final provider = context.read<TransactionProvider>();
    final deletedTransaction = transaction;
    final messenger = ScaffoldMessenger.of(context);

    provider.deleteTransaction(transaction.id);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      messenger.clearSnackBars();
      ScaffoldFeatureController? controller;
      controller = messenger.showSnackBar(
        SnackBar(
          duration: const Duration(days: 1),
          content: Text(
            '${deletedTransaction.category} dihapus',
            style: const TextStyle(color: Colors.white),
          ),
          backgroundColor: const Color(0xFF1C1B1F),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          action: SnackBarAction(
            label: 'Undo',
            textColor: const Color(0xFFFFC107),
            onPressed: () {
              provider.addTransaction(
                amount: deletedTransaction.amount,
                category: deletedTransaction.category,
                note: deletedTransaction.note,
                date: deletedTransaction.date,
              );
              controller?.close();
            },
          ),
        ),
      );
      Timer(const Duration(seconds: 5), () => controller?.close());
    });
  }

  Widget _buildItemContent(IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          _buildCategoryIcon(icon, color),
          const SizedBox(width: 12),
          Expanded(child: _buildTextInfo()),
          _buildAmountText(),
        ],
      ),
    );
  }

  Widget _buildCategoryIcon(IconData icon, Color color) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 22),
    );
  }

  Widget _buildTextInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          transaction.category,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1C1B1F),
          ),
        ),
        if (transaction.note.isNotEmpty)
          Text(
            transaction.note,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF49454F),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
      ],
    );
  }

  Widget _buildAmountText() {
    return Text(
      '–${CurrencyFormatter.format(transaction.amount)}',
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: Color(0xFFE53935),
      ),
    );
  }
}
