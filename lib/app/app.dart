import 'package:fitness_tracker/app/theme/app_colors.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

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
      // go_router and flutter_slidable still use the SDK Material libraries.
      // Remove this bridge once both dependencies migrate to material_ui.
      // ignore: deprecated_member_use
      builder: (context, child) => MaterialUiCompatibilityBridge(
        child: _WebMobileViewport(child: child ?? const SizedBox.shrink()),
      ),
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
