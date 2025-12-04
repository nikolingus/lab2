import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app/home.dart';
import '../app/bottom_nav_visibility.dart';
import '../app/currency_tab_container/currency_tab_global_state.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF3929C7);
    const backgroundColor = Color(0xFFf2f2f2);
    const secondaryColor = Color(0xFF7F7F7F);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider<CurrencyTabGlobalState>(
          create: (_) => CurrencyTabGlobalState(),
        ),
        ChangeNotifierProvider<BottomNavVisibility>(
          create: (_) => BottomNavVisibility(),
        ),
      ],
      child: MaterialApp(
        theme: ThemeData(
          primaryColor: primaryColor,
          scaffoldBackgroundColor: backgroundColor,
          appBarTheme: const AppBarTheme(
            backgroundColor: backgroundColor,
            titleTextStyle: TextStyle(
              fontFamily: 'Inter',
              fontSize: 16,
              color: Colors.black,
            ),
            centerTitle: true,
          ),
          bottomNavigationBarTheme: BottomNavigationBarThemeData(
            backgroundColor: Colors.white,
            selectedItemColor: primaryColor,
            unselectedItemColor: secondaryColor,
            selectedLabelStyle: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              color: primaryColor,
            ),
            unselectedLabelStyle: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              color: secondaryColor,
            ),
          ),
        ),
        home: const HomePage(),
      ),
    );
  }
}