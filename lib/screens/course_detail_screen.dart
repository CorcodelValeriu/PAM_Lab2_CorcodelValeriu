import 'package:flutter/material.dart';
import '../models/course.dart';
import '../widgets/skill_chip.dart';

class CourseDetailScreen extends StatelessWidget {
  const CourseDetailScreen({super.key, required this.course});
  final Course course;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 220,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            actions: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.bookmark_border)),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(course.heroImage, fit: BoxFit.cover),
                  Container(color: Colors.black.withOpacity(.25)),
                  Center(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.9),
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(8),
                      child: Icon(Icons.play_arrow_rounded, size: 48, color: cs.primary),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(course.title, style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
                        const SizedBox(height: 6),
                        Text(course.provider,
                            style: t.titleSmall?.copyWith(color: cs.primary, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 6),
                      ]),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('${course.price.toStringAsFixed(0)}\$',
                            style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
                        Text(' ${course.enrolled ~/ 1000}.${(course.enrolled % 1000) ~/ 100}k students already enrolled',
                            style: t.bodySmall),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text('Course Details', style: t.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Text(course.description, style: t.bodyMedium?.copyWith(height: 1.4)),
                TextButton(onPressed: () {}, child: const Text('Read More...')),
                const SizedBox(height: 8),

                // Stats
                Container(
                  decoration: BoxDecoration(
                    color: cs.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: cs.outlineVariant),
                  ),
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      _Stat(icon: Icons.play_circle_outline, label: 'Lectures', value: '${course.lectures}+ Lectures'),
                      const SizedBox(width: 16),
                      _Stat(icon: Icons.schedule, label: 'Learning Time', value: course.duration),
                      const SizedBox(width: 16),
                      _Stat(
                        icon: Icons.verified_outlined,
                        label: 'Certification',
                        value: course.certificate ? 'Online Certificate' : '—',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),
                Text('Skills', style: t.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Wrap(spacing: 8, runSpacing: 4, children: course.skills.map((s) => SkillChip(s)).toList()),
                const SizedBox(height: 16),

                // CTA
                FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                  child: const Text('ENROLL NOW'),
                ),
                const SizedBox(height: 8),
                Center(
                  child: TextButton(
                    onPressed: () {},
                    child: const Text('Start your 7-day free Trial'),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 24, color: cs.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, style: t.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
              Text(value, style: t.bodySmall),
            ]),
          ),
        ],
      ),
    );
  }
}
