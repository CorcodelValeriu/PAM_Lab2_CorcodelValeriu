import 'package:flutter/material.dart';
import '../models/course.dart';
import 'rating_stars.dart';
import 'progress_bar.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({
    super.key,
    required this.course,
    this.compact = false,
    this.onTap,
    this.showProgress = false,
  });

  final Course course;
  final bool compact;
  final VoidCallback? onTap;
  final bool showProgress;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final tile = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(course.thumbnail, width: compact ? 96 : 110, height: compact ? 64 : 72, fit: BoxFit.cover),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(course.title, maxLines: 2, overflow: TextOverflow.ellipsis,
                style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(course.provider, style: text.bodySmall?.copyWith(color: Colors.black54)),
            const SizedBox(height: 4),
            Row(children: [
              const Icon(Icons.school, size: 14),
              const SizedBox(width: 4),
              Text('${course.rating.toStringAsFixed(1)}', style: text.bodySmall),
              const SizedBox(width: 6),
              const RatingStars(rating: 4.7),
            ]),
            if (showProgress) ...[
              const SizedBox(height: 8),
              CourseProgressBar(value: course.progress),
              const SizedBox(height: 2),
              Text('${(course.progress * 100).round()}% Completed', style: text.labelSmall),
            ],
          ]),
        ),
      ],
    );

    return InkWell(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: tile,
        ),
      ),
    );
  }
}
