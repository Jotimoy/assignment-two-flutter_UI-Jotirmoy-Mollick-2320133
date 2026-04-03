import 'package:flutter/material.dart';
import '../widgets/header_row.dart';
import '../widgets/action_card.dart';
import '../widgets/transaction_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 18),
            const HeaderRow(),
            const SizedBox(height: 24),
            const Text(
              'Total Balance',
              style: TextStyle(color: Color(0xFF8F92A1), fontSize: 14),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF2F4CFE),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  const BoxShadow(
                    color: Color.fromRGBO(47, 76, 254, 0.18),
                    blurRadius: 30,
                    offset: Offset(0, 16),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    '\$7,000.00',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Savings: \$4,400',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Last 30 days: +\$700',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                ActionCard(icon: Icons.swap_horiz, label: 'Transfer'),
                ActionCard(icon: Icons.payment, label: 'Pay Bills'),
                ActionCard(icon: Icons.trending_up, label: 'Invest'),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Recent Transactions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                children: const [
                  TransactionTile(
                    icon: Icons.tv,
                    title: 'Netflix Subscription',
                    subtitle: 'Entertainment · Today',
                    amount: '-\$19.99',
                    color: Color(0xFFEE4B4B),
                  ),
                  TransactionTile(
                    icon: Icons.local_cafe,
                    title: 'Coffee Shop',
                    subtitle: 'Food & Drink · Today',
                    amount: '-\$4.50',
                    color: Color(0xFFEE4B4B),
                  ),
                  TransactionTile(
                    icon: Icons.attach_money,
                    title: 'Salary Deposit',
                    subtitle: 'Income · Yesterday',
                    amount: '+\$3,500.00',
                    color: Color(0xFF2F4CFE),
                  ),
                  TransactionTile(
                    icon: Icons.shopping_bag,
                    title: 'Grocery Store',
                    subtitle: 'Shopping · Yesterday',
                    amount: '-\$55.80',
                    color: Color(0xFFEE4B4B),
                  ),
                  TransactionTile(
                    icon: Icons.shopping_cart,
                    title: 'Amazon Purchase',
                    subtitle: 'Shopping · 2 days ago',
                    amount: '-\$120.45',
                    color: Color(0xFFEE4B4B),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}