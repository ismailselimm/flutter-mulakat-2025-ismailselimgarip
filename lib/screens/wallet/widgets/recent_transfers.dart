import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class RecentTransfers extends StatelessWidget {
  final List<String> transfers;

  const RecentTransfers({
    super.key,
    required this.transfers,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'RECENT TRANSFERS',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 70,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: transfers.length + 1,
            itemBuilder: (context, index) {
              if (index == transfers.length) {
                // Add button
                return Container(
                  width: 60,
                  height: 60,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.textLight.withOpacity(0.3),
                      width: 2,
                      style: BorderStyle.solid,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.add,
                    color: AppColors.textSecondary,
                  ),
                );
              }

              return Container(
                width: 60,
                height: 60,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.textLight.withOpacity(0.2),
                ),
                child: transfers[index].isNotEmpty
                    ? ClipOval(
                        child: Image.network(
                          transfers[index],
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              Icons.person,
                              color: AppColors.textSecondary,
                              size: 30,
                            );
                          },
                        ),
                      )
                    : Icon(
                        Icons.person,
                        color: AppColors.textSecondary,
                        size: 30,
                      ),
              );
            },
          ),
        ),
      ],
    );
  }
}
