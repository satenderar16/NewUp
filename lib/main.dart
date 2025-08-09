import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:newup/page_builder.dart';
import 'package:newup/theme/theme_provider.dart';
import './theme/util.dart';
import './theme/theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    /// utilizing material theme builder for advanced theme and customization options:

    TextTheme textTheme = createTextTheme(context, "Varela Round", "Poppins");
    MaterialTheme theme = MaterialTheme(textTheme);
    final themeMode = ref.watch(themeModeProvider);
    return MaterialApp(
      title: 'NewUp',
      themeMode: themeMode,
      darkTheme: theme.dark(),
      theme: theme.light(),
      home: const PageBuilder(),
    );
  }
}
