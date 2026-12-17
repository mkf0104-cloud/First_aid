// Temporary screens. Each owner moves theirs into features/<name>/
// and removes it from here.
import 'package:material_ui/material_ui.dart';

export 'guide/detail_screen.dart';
export 'guide/guide_screen.dart';

Widget _todo(String title) => Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('$title: coming soon')),
    );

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
