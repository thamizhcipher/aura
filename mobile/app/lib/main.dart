import 'package:flutter/material.dart';

import 'core/theme/tokens/aura_theme.dart';
import 'features/home/presentation/pages/home_page.dart';

void
main() {
  runApp(
    const AuraApp(),
  );
}

class AuraApp
    extends
        StatelessWidget {
  const AuraApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AuraTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }

}
