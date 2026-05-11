import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../localization/string_hardcoded.dart';
import '../../../common_widgets/glass_card.dart';

class PlanCard extends StatelessWidget {
  final String name;
  final int price;
  final String? discount;
  final bool isSelected;
  final VoidCallback onTap;

  const PlanCard({
    super.key,
    required this.name,
    required this.price,
    this.discount,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Sizes.p10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: GlassCard(
          gradient: isSelected
              ? [const Color(0x4D7C3AED), const Color(0x4D4F46E5)]
              : null,
          borderColor: isSelected
              ? AppColors.purple400
              : AppColors.primary.withValues(alpha: 0.3),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold)),
                    if (discount != null)
                      Text(discount!,
                          style: const TextStyle(
                              color: AppColors.green300, fontSize: 12)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('₸$price'.hardcoded,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                  Text('/ мес'.hardcoded,
                      style: const TextStyle(color: AppColors.purple300, fontSize: 11)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
