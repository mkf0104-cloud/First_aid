import 'package:material_ui/material_ui.dart';

import '../data/guide_topic.dart';
import '../features/placeholders.dart';
import 'shell.dart';

class Routes {
  static const home = '/';
  static const detail = '/detail';
}

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  return MaterialPageRoute(
    settings: settings,
    builder: (_) => switch (settings.name) {
      Routes.detail => DetailScreen(topic: settings.arguments as GuideTopic),
      _ => const Shell(),
    },
  );
}
