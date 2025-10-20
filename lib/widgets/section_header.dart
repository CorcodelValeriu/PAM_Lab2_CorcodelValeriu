import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionText,
    this.onAction,
  });

  final String title;
  final String? actionText;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        if (actionText != null)
          TextButton(onPressed: onAction, child: Text(actionText!, style: const TextStyle(fontWeight: FontWeight.w600))),
      ],
    );
  }
}
