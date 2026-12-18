import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/topic_icons.dart';
import '../../data/guide_topic.dart';
import '../bookmarks/bookmarks_cubit.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.topic});

  final GuideTopic topic;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(topic.title),
        actions: [
          BlocBuilder<BookmarksCubit, Set<String>>(
            builder: (context, saved) {
              final isSaved = saved.contains(topic.id);
              return IconButton(
                tooltip: isSaved ? 'Remove from saved' : 'Save',
                icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border),
                onPressed: () =>
                    context.read<BookmarksCubit>().toggle(topic.id),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Icon(
                iconForTopic(topic.id),
                size: 64,
                color: colors.onPrimaryContainer,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colors.errorContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Call 123 when',
                  style: text.titleSmall?.copyWith(
                    color: colors.onErrorContainer,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  topic.whenToCallAmbulance,
                  style: TextStyle(color: colors.onErrorContainer),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text('Steps', style: text.titleLarge),
          const SizedBox(height: 8),
          for (var i = 0; i < topic.steps.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(radius: 14, child: Text('${i + 1}')),
                  const SizedBox(width: 12),
                  Expanded(child: Text(topic.steps[i])),
                ],
              ),
            ),
          const SizedBox(height: 24),
          Text('Warnings', style: text.titleLarge),
          const SizedBox(height: 8),
          for (final warning in topic.warnings)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.warning_amber, color: colors.error, size: 20),
                  const SizedBox(width: 12),
                  Expanded(child: Text(warning)),
                ],
              ),
            ),
          const SizedBox(height: 24),
          Text('Source: ${topic.source}', style: text.bodySmall),
        ],
      ),
    );
  }
}
