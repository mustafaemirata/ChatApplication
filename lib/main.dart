import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:message/services/auth/auth_gate.dart';
import 'package:message/firebase_options.dart';
import 'package:message/theme/light_mode.dart';
import 'package:message/theme/dark_mode.dart';
import 'package:message/theme/theme_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(ChangeNotifierProvider(create: (context)=>ThemeProvider(),
  child: MyApp(),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthGate(),
      theme: lightTheme,
      darkTheme: darkMode,
      themeMode: Provider.of<ThemeProvider>(context).isDarkMode
          ? ThemeMode.dark
          : ThemeMode.light,
    );
  }
}
