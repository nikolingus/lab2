import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'currency_tab_container/currency_tab_container.dart';
import 'news_list/news_list_page.dart';
import 'currency_tab_container/currency_tab_global_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ValueNotifier<int> _selectedIndexNotifier = ValueNotifier<int>(0);

  static const List<Widget> _pages = <Widget>[
    CurrencyTabContainer(),
    NewsListPage(),
  ];

  void _onItemTapped(int index) {
    _selectedIndexNotifier.value = index;
  }

  @override
  void dispose() {
    _selectedIndexNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Scaffold(
            body: ValueListenableBuilder<int>(
              valueListenable: _selectedIndexNotifier,
              builder: (context, selectedIndex, child) {
                return _pages[selectedIndex];
              },
            ),
            bottomNavigationBar: Container(
              decoration: const BoxDecoration(
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 25,
                    offset: Offset(0.0, 0.75),
                  ),
                ],
              ),
              child: ValueListenableBuilder<int>(
                valueListenable: _selectedIndexNotifier,
                builder: (context, selectedIndex, child) {
                  final Widget currentPage = _pages[selectedIndex];
                  
                  return BottomNavigationBar(
                    currentIndex: selectedIndex,
                    onTap: _onItemTapped,
                    items: [
                      BottomNavigationBarItem(
                        icon: TabWidget(
                          assetPath: 'assets/icons/home.png',
                          isSelected: currentPage is CurrencyTabContainer,
                        ),
                        label: 'Курс Валют',
                      ),
                      BottomNavigationBarItem(
                        icon: TabWidget(
                          assetPath: 'assets/icons/news.png',
                          isSelected: currentPage is NewsListPage,
                        ),
                        label: 'Новости',
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          
          Consumer<CurrencyTabGlobalState>(
            builder: (context, state, child) {
              if (!state.showDetail || state.pages.length <= 1) {
                return const SizedBox.shrink();
              }
              return Positioned.fill(
                child: state.pages.last,
              );
            },
          ),
        ],
      ),
    );
  }
}

class TabWidget extends StatelessWidget {
  const TabWidget({
    super.key,
    required this.assetPath,
    required this.isSelected,
  });

  final String assetPath;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final BottomNavigationBarThemeData bottomBarTheme = 
        Theme.of(context).bottomNavigationBarTheme;

    return SizedBox.square(
      dimension: 24,
      child: Image.asset(
        assetPath,
        color: isSelected 
            ? bottomBarTheme.selectedItemColor 
            : bottomBarTheme.unselectedItemColor,
      ),
    );
  }
}