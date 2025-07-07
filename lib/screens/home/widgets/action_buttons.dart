import 'package:fintech_ui/utils/app_colors.dart';
import 'package:fintech_ui/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _ActionButton(
            label: 'Send',
            icon: FontAwesomeIcons.paperPlane,
            gradient: AppColors.sendButtonGradient,
          ),
          _ActionButton(
            label: 'Request',
            icon: FontAwesomeIcons.fileLines,
            gradient: AppColors.requestButtonGradient,
          ),
          _ActionButton(
            label: 'Pay',
            icon: FontAwesomeIcons.arrowRight,
            gradient: AppColors.payButtonGradient,
          ),
          _ActionButton(
            label: 'Top Up',
            icon: FontAwesomeIcons.t,
            gradient: AppColors.topUpButtonGradient,
            isIconInCircle: true,
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.icon,
    required this.gradient,
    this.isIconInCircle = false,
  });

  final String label;
  final IconData icon;
  final List<Color> gradient;
  final bool isIconInCircle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      height: 72,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          isIconInCircle
              ? Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
                child: Icon(icon, color: gradient.last, size: 16),
              )
              : Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 4),
          Text(label, style: AppStyles.buttonText.copyWith(fontSize: 12)),
        ],
      ),
    );
  }
}
