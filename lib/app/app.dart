import 'package:flutter/material.dart';

import 'router/app_router.dart';
import 'shell/app_shell.dart';
import 'theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Seekho Khelo Jeeto',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      routerConfig: AppRouter.router,
      builder: (BuildContext context, Widget? child) => AppShell(child: child ?? const SizedBox.shrink()),
    );
  }
}
