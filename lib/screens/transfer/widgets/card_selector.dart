import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class CardSelector extends StatelessWidget {
  final String salaryCardNumber;
  final double salaryCardPrice;
  final String familyCardNumber;
  final double familyCardPrice;

  const CardSelector({
    super.key,
    required this.salaryCardNumber,
    required this.salaryCardPrice,
    required this.familyCardNumber,
    required this.familyCardPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Choose Card',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        _CardItem(
          title: 'SALARY',
          amount: salaryCardPrice,
          cardNumber: salaryCardNumber,
          color: AppColors.primary,
        ),
        const SizedBox(height: 16),
        _CardItem(
          title: 'FAMILY',
          amount: familyCardPrice,
          cardNumber: familyCardNumber,
          color: AppColors.textPrimary,
        ),
      ],
    );
  }
}

class _CardItem extends StatelessWidget {
  final String title;
  final double amount;
  final String cardNumber;
  final Color color;

  const _CardItem({
    required this.title,
    required this.amount,
    required this.cardNumber,
    required this.color,
  });

  String _formatCardNumber(String number) {
    if (number.length < 4) return number;
    final lastFour = number.substring(number.length - 4);
    return '**** **** $lastFour';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  letterSpacing: 1,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.credit_card,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _formatCardNumber(cardNumber),
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 14,
                  letterSpacing: 1,
                ),
              ),
              Text(
                '10/28',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
