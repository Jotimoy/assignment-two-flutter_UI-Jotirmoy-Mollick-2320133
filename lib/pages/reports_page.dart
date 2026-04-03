import 'package:flutter/material.dart';
import '../widgets/header_row.dart';
import '../widgets/spending_row.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 18),
              const HeaderRow(),
              const SizedBox(height: 24),
              const Text(
                'Monthly Spending Report',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromRGBO(0, 0, 0, 0.04),
                      blurRadius: 24,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Total Expenses (Last 30 days)',
                      style: TextStyle(color: Color(0xFF8F92A1), fontSize: 14),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '-\$1200.00',
                      style: TextStyle(
                        color: Color(0xFFEE4B4B),
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Up 7% from last month',
                      style: TextStyle(color: Color(0xFFEE4B4B), fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Spending Breakdown',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 16),
              const SpendingRow(
                label: 'Food & Drink',
                amount: '\$770.00',
                percent: '35%',
                color: Color(0xFFEA4C4C),
                value: 0.88,
              ),
              const SpendingRow(
                label: 'Shopping',
                amount: '\$300.00',
                percent: '25%',
                color: Color(0xFF6D6BE1),
                value: 0.7,
              ),
              const SpendingRow(
                label: 'Housing',
                amount: '\$380.00',
                percent: '22%',
                color: Color(0xFFF6BC3D),
                value: 0.6,
              ),
              const SpendingRow(
                label: 'Transport',
                amount: '\$250.00',
                percent: '12%',
                color: Color(0xFF1BC777),
                value: 0.4,
              ),
              const SpendingRow(
                label: 'Other',
                amount: '\$70.00',
                percent: '6%',
                color: Color(0xFF9EA4D6),
                value: 0.2,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
