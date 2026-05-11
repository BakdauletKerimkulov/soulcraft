import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';

class SettingsRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final String? trailing;

  const SettingsRow({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: Sizes.p16, vertical: Sizes.p14),
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0x33A855F7))),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.purple400),
            gapW12,
            Expanded(
                child: Text(label, style: const TextStyle(color: AppColors.purple100))),
            if (trailing != null)
              Container(
                margin: const EdgeInsets.only(right: Sizes.p8),
                padding: const EdgeInsets.symmetric(horizontal: Sizes.p6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.amber400,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(trailing!,
                    style: const TextStyle(
                        color: Color(0xFF78350F),
                        fontSize: 9,
                        fontWeight: FontWeight.bold)),
              ),
            const Icon(Icons.chevron_right, color: AppColors.purple400),
          ],
        ),
      ),
    );
  }
}
