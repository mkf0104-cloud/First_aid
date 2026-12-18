// Temporary screens. Each owner moves theirs into features/<name>/
// and removes it from here.
import 'package:material_ui/material_ui.dart';

export 'bookmarks/bookmarks_screen.dart';
export 'guide/detail_screen.dart';
export 'guide/guide_screen.dart';
export 'search/search_screen.dart';

Widget _todo(String title) => Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('$title: coming soon')),
    );

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});
  @override
  Widget build(BuildContext context) => _todo('Emergency');
}
