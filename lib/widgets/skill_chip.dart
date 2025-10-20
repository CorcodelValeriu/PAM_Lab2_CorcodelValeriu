import 'package:flutter/material.dart';

class SkillChip extends StatelessWidget {
  const SkillChip(this.skill, {super.key});
  final String skill;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(skill),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      visualDensity: VisualDensity.compact,
      side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
    );
  }
}
