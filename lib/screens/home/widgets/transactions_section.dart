import 'package:fintech_ui/utils/app_colors.dart';
import 'package:fintech_ui/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class TransactionsSection extends StatelessWidget {
  const TransactionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Transactions', style: AppStyles.subheading),
            Text('See All', style: AppStyles.accent),
          ],
        ),
        const SizedBox(height: 16),
        const _DateHeader('Today'),
        const _TransactionItem(
          name: 'Mike Lee',
          description: 'Transfer',
          amount: '-\$230',
          amountColor: AppColors.debit,
          icon: FontAwesomeIcons.arrowUp,
          iconBgColor: Color(0xFF2B2D42),
        ),
        const SizedBox(height: 10),
        const _TransactionItem(
          name: 'Emma Blake',
          description: 'Payment Received',
          amount: '+\$400',
          amountColor: AppColors.credit,
          icon: FontAwesomeIcons.arrowDown,
          iconBgColor: Color(0xFF2B2D42),
        ),
        const SizedBox(height: 16),
        const _DateHeader('Yesterday'),
        const _TransactionItem(
          name: 'Starbucks',
          description: 'Coffee',
          amount: '-\$12.50',
          amountColor: AppColors.debit,
          icon: FontAwesomeIcons.mugSaucer,
          iconBgColor: Color(0xFF006241),
        ),
      ],
    );
  }
}

class _DateHeader extends StatelessWidget {
  const _DateHeader(this.date);
  final String date;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        date,
        style: AppStyles.body.copyWith(color: AppColors.textSecondary),
      ),
    );
  }
}

class _TransactionItem extends StatelessWidget {
  const _TransactionItem({
    required this.name,
    required this.description,
    required this.amount,
    required this.amountColor,
    required this.icon,
    required this.iconBgColor,
  });

  final String name;
  final String description;
  final String amount;
  final Color amountColor;
  final IconData icon;
  final Color iconBgColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white70, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppStyles.body.copyWith(color: AppColors.textPrimary),
                ),
                Text(description, style: AppStyles.body),
              ],
            ),
          ),
          Text(
            amount,
            style: AppStyles.body.copyWith(
              color: amountColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
