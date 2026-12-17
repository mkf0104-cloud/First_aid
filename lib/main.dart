import 'package:material_ui/material_ui.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

import 'core/routes.dart';
import 'core/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('guide');
  await Hive.openBox('bookmarks');
  runApp(const FirstAidApp());
}

class FirstAidApp extends StatelessWidget {
  const FirstAidApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Add app-wide providers (MultiBlocProvider) here at merge time.
    return MaterialApp(
      title: 'First Aid',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      onGenerateRoute: onGenerateRoute,
    );
  }
}
