import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'widgets/currency_info_card.dart';
import '../currency_tab_container/currency_tab_global_state.dart';

class CurrencyDetailPage extends StatelessWidget {
  const CurrencyDetailPage({
    super.key, 
    required this.title,
    required this.currentPrice,
  });

  final String title;
  final String currentPrice;

  static const double _defaultLeadingWidth = 56;
  static const double _titleSpacing = 24;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> priceHistory = [
      {'date': 'Ср. 10:47 05.02.25', 'price': currentPrice, 'isUp': true},
      {'date': 'Вт. 15:30 04.02.25', 'price': '59.50', 'isUp': false},
      {'date': 'Пн. 09:15 03.02.25', 'price': '61.20', 'isUp': true},
      {'date': 'Вс. 12:45 02.02.25', 'price': '60.80', 'isUp': false},
      {'date': 'Сб. 14:20 01.02.25', 'price': '59.90', 'isUp': true},
    ];

    return Material(
      color: Colors.white,
      child: Scaffold(
        appBar: AppBar(
          leadingWidth: CurrencyDetailPage._defaultLeadingWidth + CurrencyDetailPage._titleSpacing,
          titleSpacing: CurrencyDetailPage._titleSpacing,
          leading: IconButton(
            onPressed: () {
              Provider.of<CurrencyTabGlobalState>(context, listen: false).hideDetailPage();
            },
            icon: const Icon(Icons.arrow_back),
          ),
          title: Text(title),
        ),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(22, 10, 22, 40),
          child: Column(
            children: [
              for (int i = 0; i < priceHistory.length; i++)
                Padding(
                  padding: i == 0 ? EdgeInsets.zero : const EdgeInsets.only(top: 10),
                  child: CurrencyInfoCard(
                    date: priceHistory[i]['date'] as String,
                    price: priceHistory[i]['price'] as String,
                    isUp: priceHistory[i]['isUp'] as bool,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}