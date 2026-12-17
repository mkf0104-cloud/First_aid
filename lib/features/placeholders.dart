// Temporary screens. Each owner moves theirs into features/<name>/
// and updates the import in shell.dart or routes.dart.
import 'package:material_ui/material_ui.dart';

import '../data/guide_topic.dart';

Widget _todo(String title) => Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('$title: coming soon')),
    );

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => _todo('First aid guide');
}

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});
  @override
  Widget build(BuildContext context) => _todo('Search');
}

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});
  @override
  Widget build(BuildContext context) => _todo('Saved');
}

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});
  @override
  Widget build(BuildContext context) => _todo('Emergency');
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.topic});
  final GuideTopic topic;
  @override
  Widget build(BuildContext context) => _todo(topic.title);
}
