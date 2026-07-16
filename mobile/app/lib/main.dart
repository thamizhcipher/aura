import 'package:flutter/material.dart';

import 'core/router/app_router.dart';
import 'core/theme/tokens/aura_theme.dart';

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
  Widget build(
    BuildContext context,
  ) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      theme: AuraTheme.dark,
      debugShowCheckedModeBanner: false,
    );
  }
}
