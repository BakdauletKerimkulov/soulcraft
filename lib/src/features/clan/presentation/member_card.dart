import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';
import '../../../constants/app_theme.dart';
import '../../../common_widgets/glass_card.dart';
import '../../../localization/string_hardcoded.dart';

class MemberCard extends StatelessWidget {
  const MemberCard({
    super.key,
    required this.name,
    required this.role,
    required this.level,
    required this.contribution,
    required this.isOnline,
  });

  final String name;
  final String role;
  final int level;
  final int contribution;
  final bool isOnline;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Sizes.p10),
      child: GlassCard(
        padding: const EdgeInsets.all(Sizes.p14),
        child: Row(
          children: [
            Stack(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(colors: [
                      AppColors.primaryDark,
                      AppColors.indigoDark
                    ]),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                      child: Text('👤', style: TextStyle(fontSize: 22))),
                ),
                if (isOnline)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: AppColors.green500,
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: AppColors.purple950, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            gapW12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(name,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                      if (role == 'Лидер')
                        const Padding(
                          padding: EdgeInsets.only(left: Sizes.p4),
                          child: Icon(Icons.workspace_premium,
                              size: 16, color: AppColors.amber400),
                        ),
                    ],
                  ),
                  Text('$role • Ур. $level'.hardcoded,
                      style: const TextStyle(
                          color: AppColors.purple300, fontSize: 12)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('Вклад'.hardcoded,
                    style: const TextStyle(
                        color: AppColors.purple400, fontSize: 11)),
                Text('$contribution',
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
