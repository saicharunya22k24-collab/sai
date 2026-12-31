import 'package:material_ui/material_ui.dart';

import '../core/app_localizations.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.calculatorTitle)),
      body: Center(child: Text(l10n.calculatorBody)),
    );
  }
}
