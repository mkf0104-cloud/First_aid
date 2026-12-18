import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'features/bookmarks/bookmarks_cubit.dart';
import 'core/routes.dart';
import 'core/theme.dart';
import 'data/guide_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('guide');
  await Hive.openBox('bookmarks');

  final repository = GuideRepository();
  await repository.seed();
  unawaited(repository.sync());
  runApp(
    RepositoryProvider.value(
      value: repository,
      child: BlocProvider(
        create: (_) => BookmarksCubit(),
        child: const FirstAidApp(),
      ),
    ),
  );
}

class FirstAidApp extends StatelessWidget {
  const FirstAidApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'First Aid',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      onGenerateRoute: onGenerateRoute,
    );
  }
}
