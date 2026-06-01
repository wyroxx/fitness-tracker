import 'package:fitness_tracker/app/theme/app_colors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'router.dart';
import 'theme/app_theme.dart';

class FitnessApp extends ConsumerWidget {
  const FitnessApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      builder: (context, child) =>
          _WebMobileViewport(child: child ?? const SizedBox.shrink()),
      routerConfig: router,
    );
  }
}

class _WebMobileViewport extends StatelessWidget {
  const _WebMobileViewport({required this.child});

  static const double _maxWidth = 460;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenSize = mediaQuery.size;

    if (!kIsWeb || screenSize.width <= _maxWidth) {
      return child;
    }

    return ColoredBox(
      color: AppColors.background,
      child: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: _maxWidth,
          height: screenSize.height,
          child: MediaQuery(
            data: mediaQuery.copyWith(size: Size(_maxWidth, screenSize.height)),
            child: ClipRect(child: child),
          ),
        ),
      ),
    );
  }
}
