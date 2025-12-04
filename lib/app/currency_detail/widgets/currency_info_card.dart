import 'package:flutter/material.dart';

class CurrencyInfoCard extends StatelessWidget {
  final String date;
  final String price;
  final bool isUp;

  const CurrencyInfoCard({
    super.key,
    required this.date,
    required this.price,
    required this.isUp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 24, 8, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text(
                date,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: Text(
              price,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: isUp ? const Color(0xFF1FD522) : Colors.red,
              ),
            ),
          ),
          Image.asset(
            isUp ? 'assets/icons/arrow_up.png' : 'assets/icons/arrow_down.png',
            width: 10,
            height: 10,
          ),
        ],
      ),
    );
  }
}