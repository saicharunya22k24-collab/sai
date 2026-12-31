import 'package:material_ui/material_ui.dart';

import '../core/app_localizations.dart';
import '../widgets/language_selector.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.guideTitle),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: LanguageButton(),
          ),
        ],
      ),
      body: Center(child: Text(l10n.guideBody)),
    );
  }
}
