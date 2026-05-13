import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../models/transaction_model.dart';
import '../providers/transaction_provider.dart';
import '../widgets/add_transaction_sheet.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_list_item.dart';
import 'history_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _showAddSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AddTransactionSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: _buildAppBar(context),
      body: Consumer<TransactionProvider>(
        builder: (context, provider, _) {
          final now = DateTime.now();

          final todayTransactions = provider.transactions.where((t) =>
              t.date.year == now.year &&
              t.date.month == now.month &&
              t.date.day == now.day).toList();

          final monthTransactions = provider.getTransactionsByMonth(
            now.year,
            now.month,
          );
          final monthTotal =
              monthTransactions.fold(0.0, (sum, t) => sum + t.amount);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SummaryCard(
                totalExpenses: monthTotal,
                transactionCount: monthTransactions.length,
              ),
              _buildSectionHeader(),
              Expanded(
                child: todayTransactions.isEmpty
                    ? _buildEmptyState()
                    : _buildTransactionList(todayTransactions),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddSheet(context),
        icon: const Icon(Icons.add),
        label: const Text(
          'Tambah',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFF5F5F5),
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      title: const Text(
        'MoneyLog',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Color(0xFF1C1B1F),
        ),
      ),
      actions: [
        IconButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const HistoryScreen()),
          ),
          icon: const Icon(
            Icons.history_rounded,
            color: Color(0xFF6750A4),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader() {
    final now = DateTime.now();
    final dateLabel = DateFormat('EEEE, d MMM', 'id_ID').format(now);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Transaksi Hari Ini',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1C1B1F),
            ),
          ),
          Text(
            dateLabel,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF49454F),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionList(List<TransactionModel> transactions) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: transactions.length,
          separatorBuilder: (_, __) => const Divider(
            height: 1,
            indent: 74,
            endIndent: 16,
            color: Color(0xFFF0F0F0),
          ),
          itemBuilder: (context, index) {
            return TransactionListItem(
              transaction: transactions[index],
            );
          },
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              color: Color(0xFFEDE7F6),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.receipt_long_outlined,
              size: 40,
              color: Color(0xFF6750A4),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Belum ada transaksi',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1C1B1F),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tap tombol Tambah untuk\nmencatat pengeluaran pertama',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF49454F),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
