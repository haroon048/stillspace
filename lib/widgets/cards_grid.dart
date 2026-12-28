import 'package:flutter/material.dart';

import 'responsive.dart';

/// Responsive card grid: 3 columns desktop, 2 tablet, 1 mobile.
/// Uses Wrap so cards can have natural heights (no overflow).
class CardsGrid extends StatelessWidget {
  final List<Widget> children;
  final double spacing;

  const CardsGrid({super.key, required this.children, this.spacing = 24});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = Responsive.columns(constraints.maxWidth);
        final itemWidth =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final child in children)
              SizedBox(width: itemWidth, child: child),
          ],
        );
      },
    );
  }
}
