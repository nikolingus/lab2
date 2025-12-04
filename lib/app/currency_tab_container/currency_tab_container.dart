import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'currency_tab_global_state.dart';

class CurrencyTabContainer extends StatefulWidget {
  const CurrencyTabContainer({super.key});

  @override
  State<CurrencyTabContainer> createState() => _CurrencyTabContainerState();
}

class _CurrencyTabContainerState extends State<CurrencyTabContainer> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CurrencyTabGlobalState>(context, listen: false).initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CurrencyTabGlobalState>(
      builder: (_, CurrencyTabGlobalState state, __) {
        if (state.pages.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return state.pages.first;
      },
    );
  }
}