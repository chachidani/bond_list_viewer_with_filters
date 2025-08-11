import 'package:flutter/material.dart';
import 'screens/bond_list_screen.dart';

void main() {
  runApp(const BondListApp());
}

class BondListApp extends StatelessWidget {
  const BondListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bond List Viewer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      home: const BondListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
