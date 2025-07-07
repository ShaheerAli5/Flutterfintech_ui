import 'package:flutter/material.dart';
import 'package:fintech_ui/screens/home/widgets/action_buttons.dart';
import 'package:fintech_ui/screens/home/widgets/balance_card.dart';
import 'package:fintech_ui/screens/home/widgets/my_cards_section.dart';
import 'package:fintech_ui/screens/home/widgets/statistics_section.dart';
import 'package:fintech_ui/screens/home/widgets/transactions_section.dart';
import 'package:fintech_ui/utils/app_styles.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const HomeScreen({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            elevation: 0,
            pinned: true,
            title: Text(
              'Hello, Shaheer',
              style: AppStyles.subheading.copyWith(
                color: isDarkMode ? Colors.white : Colors.black,
              ),
            ),
            actions: [
              // Theme Toggle Button
              Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: GestureDetector(
                  onTap: toggleTheme,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: isDarkMode
                            ? [Colors.grey.shade900, Colors.black]
                            : [Colors.yellow.shade600, Colors.orange.shade400],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      isDarkMode ? Icons.light_mode : Icons.dark_mode,
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(right: 16.0),
                child: CircleAvatar(
                  radius: 22,
                  backgroundImage: NetworkImage(
                    'https://scontent.fskt3-1.fna.fbcdn.net/v/t39.30808-6/342378783_239040931993249_2643725736299924308_n.jpg?...', // truncated
                  ),
                ),
              ),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            sliver: SliverList(
              delegate: SliverChildListDelegate(const [
                SizedBox(height: 10),
                BalanceCard(),
                SizedBox(height: 30),
                ActionButtons(),
                SizedBox(height: 30),
                MyCardsSection(),
                SizedBox(height: 30),
                StatisticsSection(),
                SizedBox(height: 30),
                TransactionsSection(),
                SizedBox(height: 20),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
