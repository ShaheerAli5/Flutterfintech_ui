import 'dart:math';

import 'package:fintech_ui/screens/card_details/card_details_screen.dart';
import 'package:fintech_ui/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MyCardsSection extends StatelessWidget {
  const MyCardsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('My Cards', style: AppStyles.subheading),
        const SizedBox(height: 16),
        const SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _Card(
                amount: '\$1,420.80',
                cardNumber: '•••• 5678',
                gradient: [Color(0xFF2E335A), Color(0xFF1C1B33)],
              ),
              SizedBox(width: 16),
              _Card(
                amount: '\$2,750.15',
                cardNumber: '•••• 9012',
                gradient: [Color(0xFF4B3674), Color(0xFF2C224A)],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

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
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 800),
            pageBuilder:
                (context, animation, secondaryAnimation) => FadeTransition(
                  opacity: animation,
                  child: CardDetailsScreen(
                    amount: amount,
                    cardNumber: cardNumber,
                    gradient: gradient,
                  ),
                ),
          ),
        );
      },
      child: Hero(
        tag: cardNumber,
        flightShuttleBuilder: (
          flightContext,
          animation,
          flightDirection,
          fromHeroContext,
          toHeroContext,
        ) {
          final isReturning = flightDirection == HeroFlightDirection.pop;

          return AnimatedBuilder(
            animation: animation,
            builder: (context, child) {
              final val = isReturning ? (1 - animation.value) : animation.value;
              final rotate = val * pi;

              return Transform(
                transform:
                    Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..rotateY(rotate),
                alignment: Alignment.center,
                child:
                    rotate > pi / 2
                        ? Transform.rotate(
                          angle: pi,
                          child: toHeroContext.widget,
                        )
                        : fromHeroContext.widget,
              );
            },
          );
        },
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: 200,
            height: 120,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 15,
                  spreadRadius: -5,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(
                      FontAwesomeIcons.solidCreditCard,
                      color: Colors.white70,
                      size: 24,
                    ),
                    Text(
                      'VISA',
                      style: AppStyles.body.copyWith(
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(amount, style: AppStyles.cardAmount),
                    const SizedBox(height: 4),
                    Text(
                      cardNumber,
                      style: AppStyles.body.copyWith(letterSpacing: 2),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
