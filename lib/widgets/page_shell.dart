import 'package:flutter/material.dart';
import 'package:travel_budget_app/core/theme/app_theme.dart';

/// Solid page background from [DraftingDeskTheme] — no gradients.
class PageShell extends StatelessWidget {
  const PageShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final desk = Theme.of(context).extension<DraftingDeskTheme>()!;
    return ColoredBox(color: desk.pageBackground, child: child);
  }
}
