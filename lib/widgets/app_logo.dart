
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppLogo extends StatelessWidget {
  final double fontSize;
  final bool showSubtitle;

  const AppLogo({
    super.key,
    this.fontSize = 28,
    this.showSubtitle = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final soundColor = isDark ? Colors.white : Colors.black;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
            ),
            children: [
              TextSpan(
                text: 'SOUND',
                style: TextStyle(color: soundColor),
              ),
              const TextSpan(
                text: 'SONG',
                style: TextStyle(color: AppColors.lime),
              ),
            ],
          ),
        ),
        if (showSubtitle) ...[
          const SizedBox(height: 4),
          Text(
            'YOUR MUSIC, YOUR MOMENT',
            style: TextStyle(
              fontSize: fontSize * 0.32,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.8,
              color: Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withValues(alpha: 0.6),
            ),
          ),
        ],
      ],
    );
  }
}
