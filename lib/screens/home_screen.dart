import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../widgets/course_card.dart';
import '../widgets/category_chip.dart';
import '../widgets/section_header.dart';
import 'course_detail_screen.dart';
import '../models/course.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.userName});
  final String userName;

  void _open(BuildContext context, Course c) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => CourseDetailScreen(course: c)));
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leadingWidth: 0,
        title: Align(
          alignment: Alignment.centerLeft,
          child: RichText(
            text: TextSpan(
              text: 'Welcome ',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(color: cs.onBackground),
              children: [
                TextSpan(text: userName, style: TextStyle(color: cs.primary, fontWeight: FontWeight.w800)),
              ],
            ),
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded)),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          // Search
          TextField(
            decoration: InputDecoration(
              hintText: 'Search',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 16),

          // Continue Watching
          const SectionHeader(title: 'Continue Watching'),
          const SizedBox(height: 8),
          ...mockCourses.take(2).map((c) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: CourseCard(course: c, onTap: () => _open(context, c), showProgress: true),
          )),

          const SizedBox(height: 8),

          // Categories
          const SectionHeader(title: 'Categories', actionText: 'See All'),
          const SizedBox(height: 8),
          Wrap(children: categories.map((e) => CategoryChip(e)).toList()),

          const SizedBox(height: 16),

          // Suggestions
          const SectionHeader(title: 'Suggestions for You', actionText: 'See All'),
          const SizedBox(height: 8),
          SizedBox(
            height: 160,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, i) {
                final c = mockCourses[i % mockCourses.length];
                return SizedBox(
                  width: 260,
                  child: CourseCard(
                    compact: true,
                    course: c,
                    onTap: () => _open(context, c),
                  ),
                );
              },
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemCount: 6,
            ),
          ),

          const SizedBox(height: 16),

          // Top courses (grid)
          const SectionHeader(title: 'Top Courses', actionText: 'See All'),
          const SizedBox(height: 8),
          GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: topCourses.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: .9,
            ),
            itemBuilder: (_, i) {
              final c = topCourses[i];
              return InkWell(
                onTap: () => _open(context, c),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: AspectRatio(
                          aspectRatio: 16 / 9,
                          child: Image.network(c.thumbnail, fit: BoxFit.cover),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(c.title, maxLines: 2, overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star, size: 14),
                          const SizedBox(width: 4),
                          Text(c.rating.toStringAsFixed(1), style: Theme.of(context).textTheme.bodySmall),
                        ],
                      ),
                    ]),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
