import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/routes.dart';
import '../../data/guide_repository.dart';
import '../../data/guide_topic.dart';
import 'guide_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GuideCubit(context.read<GuideRepository>()),
      child: Scaffold(
        appBar: AppBar(title: const Text('First aid guide')),
        body: BlocBuilder<GuideCubit, List<GuideTopic>>(
          builder: (context, topics) {
            if (topics.isEmpty) {
              return const Center(child: Text('No guides available'));
            }
            // Group topics by category, keeping their order.
            final groups = <String, List<GuideTopic>>{};
            for (final topic in topics) {
              groups.putIfAbsent(topic.category, () => []).add(topic);
            }
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final entry in groups.entries) ...[
                  Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 8),
                    child: Text(
                      entry.key,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  for (final topic in entry.value)
                    Card(
                      child: ListTile(
                        title: Text(topic.title),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.pushNamed(
                          context,
                          Routes.detail,
                          arguments: topic,
                        ),
                      ),
                    ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
