import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';

class Pill extends StatelessWidget {
  final Widget child;
  final Color bg;
  final Color border;
  final EdgeInsetsGeometry padding;
  const Pill({
    super.key,
    required this.child,
    required this.bg,
    required this.border,
    this.padding = const EdgeInsets.symmetric(horizontal: Sizes.p12, vertical: Sizes.p6),
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: border),
      ),
      child: child,
    );
  }
}
