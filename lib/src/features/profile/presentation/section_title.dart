import 'package:flutter/material.dart';
import '../../../constants/app_sizes.dart';

/// Padded bold title used at the top of profile sections
/// (notifications, account, etc.).
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(Sizes.p16, Sizes.p16, Sizes.p16, Sizes.p8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
