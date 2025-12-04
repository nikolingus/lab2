import 'package:flutter/material.dart';
import 'widgets/currency_card.dart';
import 'widgets/search_view.dart';

class CurrencyListPage extends StatelessWidget {
  const CurrencyListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> currencyData = [
      {
        'currencyCode': 'USD',
        'title': 'Доллар США',
        'subtitle': 'Соединенные Штаты',
        'price': '92.50',
      },
      {
        'currencyCode': 'EUR',
        'title': 'Евро',
        'subtitle': 'Европейский союз',
        'price': '99.85',
      },
      {
        'currencyCode': 'GBP',
        'title': 'Фунт стерлингов',
        'subtitle': 'Великобритания',
        'price': '115.20',
      },
      {
        'currencyCode': 'JPY',
        'title': 'Японская иена',
        'subtitle': 'Япония',
        'price': '0.65',
      },
      {
        'currencyCode': 'AUD',
        'title': 'Австралийский доллар',
        'subtitle': 'Австралия',
        'price': '60.99',
      },
      {
        'currencyCode': 'CAD',
        'title': 'Канадский доллар',
        'subtitle': 'Канада',
        'price': '68.40',
      },
      {
        'currencyCode': 'CHF',
        'title': 'Швейцарский франк',
        'subtitle': 'Швейцария',
        'price': '103.75',
      },
      {
        'currencyCode': 'CNY',
        'title': 'Китайский юань',
        'subtitle': 'Китай',
        'price': '12.85',
      },
      {
        'currencyCode': 'NZD',
        'title': 'Новозеландский доллар',
        'subtitle': 'Новая Зеландия',
        'price': '55.30',
      },
      {
        'currencyCode': 'RUB',
        'title': 'Российский рубль',
        'subtitle': 'Россия',
        'price': '1.00',
      },
      {
        'currencyCode': 'INR',
        'title': 'Индийская рупия',
        'subtitle': 'Индия',
        'price': '1.12',
      },
      {
        'currencyCode': 'BRL',
        'title': 'Бразильский реал',
        'subtitle': 'Бразилия',
        'price': '18.45',
      },
      {
        'currencyCode': 'KRW',
        'title': 'Южнокорейская вона',
        'subtitle': 'Южная Корея',
        'price': '0.070',
      },
      {
        'currencyCode': 'MXN',
        'title': 'Мексиканское песо',
        'subtitle': 'Мексика',
        'price': '5.45',
      },
      {
        'currencyCode': 'SGD',
        'title': 'Сингапурский доллар',
        'subtitle': 'Сингапур',
        'price': '68.90',
      },
      {
        'currencyCode': 'HKD',
        'title': 'Гонконгский доллар',
        'subtitle': 'Гонконг',
        'price': '11.85',
      },
      {
        'currencyCode': 'NOK',
        'title': 'Норвежская крона',
        'subtitle': 'Норвегия',
        'price': '8.75',
      },
      {
        'currencyCode': 'SEK',
        'title': 'Шведская крона',
        'subtitle': 'Швеция',
        'price': '8.95',
      },
      {
        'currencyCode': 'TRY',
        'title': 'Турецкая лира',
        'subtitle': 'Турция',
        'price': '2.85',
      },
      {
        'currencyCode': 'ZAR',
        'title': 'Южноафриканский рэнд',
        'subtitle': 'Южная Африка',
        'price': '5.10',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Курс Валют')),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(22, 10, 22, 40),
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.only(bottom: 30),
              child: SearchView(),
            ),
            
            // Способ 1
            Expanded(
              child: ListView.builder(
                itemCount: currencyData.length,
                itemBuilder: (context, index) {
                  final data = currencyData[index];
                  return Padding(
                    padding: index == 0
                        ? EdgeInsets.zero
                        : const EdgeInsets.only(top: 10),
                    child: CurrencyCard(
                      currencyCode: data['currencyCode'] as String,
                      title: data['title'] as String,
                      subtitle: data['subtitle'] as String?,
                      price: data['price'] as String,
                      isFavorite: index.isEven,
                    ),
                  );
                },
              ),
            ),
            
            
            // Способ 2
            /* 
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    for (int i = 0; i < currencyData.length; i++)
                      Padding(
                        padding: i == 0
                            ? EdgeInsets.zero
                            : const EdgeInsets.only(top: 10),
                        child: CurrencyCard(
                          currencyCode: currencyData[i]['currencyCode'] as String,
                          title: currencyData[i]['title'] as String,
                          subtitle: currencyData[i]['subtitle'] as String?,
                          price: currencyData[i]['price'] as String,
                          isFavorite: i.isEven,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            */
          ],
        ),
      ),
    );
  }
}