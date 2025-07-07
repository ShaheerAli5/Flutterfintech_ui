import 'package:fintech_ui/utils/app_colors.dart';
import 'package:fintech_ui/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CardDetailsScreen extends StatelessWidget {
  const CardDetailsScreen({
    super.key,
    required this.amount,
    required this.cardNumber,
    required this.gradient,
  });

  final String amount;
  final String cardNumber;
  final List<Color> gradient;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Card Details', style: AppStyles.subheading),
      ),
      backgroundColor: const Color(0xFF1C1B33),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: cardNumber,
                child: Material(
                  color: Colors.transparent,
                  child: _Card(
                    amount: amount,
                    cardNumber: cardNumber,
                    gradient: gradient,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Text('Recent Transactions', style: AppStyles.subheading),
              const SizedBox(height: 10),
              const _DateHeader('Today'),
              const _TransactionItem(
                name: 'Apple Store',
                description: 'Macbook Pro',
                amount: '-\$2,499',
                amountColor: AppColors.debit,
                icon: FontAwesomeIcons.apple,
                iconBgColor: Color(0xFF4E4E4E),
              ),
              const SizedBox(height: 10),
              const _TransactionItem(
                name: 'Upwork',
                description: 'Payment Received',
                amount: '+\$800',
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
          ),
        ),
      ),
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

// Re-using the _Card widget from MyCardsSection for consistency
// Note: In a real app, this would be a shared widget
class _Card extends StatelessWidget {
  const _Card({
    required this.amount,
    required this.cardNumber,
    required this.gradient,
  });

  final String amount;
  final String cardNumber;
  final List<Color> gradient;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 220,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: -5,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Content of the card
          Text(
            'Balance',
            style: AppStyles.body.copyWith(color: Colors.white70),
          ),
          Text(amount, style: AppStyles.heading.copyWith(fontSize: 36)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                cardNumber,
                style: AppStyles.body.copyWith(letterSpacing: 2, fontSize: 18),
              ),
              Text(
                'VISA',
                style: AppStyles.body.copyWith(
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
