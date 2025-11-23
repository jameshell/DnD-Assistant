import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_platzi_1/theme_provider.dart';
import 'package:flutter_platzi_1/screens/home_screen.dart';
import 'package:flutter_platzi_1/screens/profile_screen.dart';
import 'package:flutter_platzi_1/screens/sounds_screen.dart';
import 'package:flutter_platzi_1/screens/ambience_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'D&D Assistant',
            theme: themeProvider.currentTheme,
            home: const RecipeBook(),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}

class RecipeBook extends StatelessWidget {
  const RecipeBook({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final primaryColor = themeProvider.currentTheme.primaryColor;

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('D&D Assistant'),
          titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20),
          backgroundColor: primaryColor,
        ),
        bottomNavigationBar: TabBar(
          tabs: [
              const Tab(icon: Icon(Icons.home), text: 'Home'),
              const Tab(icon: Icon(Icons.library_music), text: 'Sounds'),
              const Tab(icon: Icon(Icons.equalizer), text: 'Ambience'),
              const Tab(icon: Icon(Icons.person), text: 'Profile'),
            ],
          indicatorColor: primaryColor,
          labelColor: primaryColor,
          unselectedLabelColor: Colors.grey,
        ),
        body: const TabBarView(children: [
            HomeScreen(),
            SoundsScreen(),
            AmbienceScreen(),
            ProfileScreen(),
          ]),
      ),
    );
  }
}
