import 'package:flutter/material.dart';
import 'package:watch_it/watch_it.dart';
import 'package:zmusic_one/ui/router/app_router.dart';

void main() {
  // Ensure all services are loaded before app is started
  WidgetsFlutterBinding.ensureInitialized();
  di.registerSingleton<AppRouter>(AppRouter());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  // Setup valuelistner for colorscheme
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      darkTheme: ThemeData(
        //brightness: Brightness.dark,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple, brightness: Brightness.dark),
      ),
      themeMode: ThemeMode.dark,
      routerConfig: di<AppRouter>().config(navigatorObservers: () => [HeroController()],),
    );
  }
}
