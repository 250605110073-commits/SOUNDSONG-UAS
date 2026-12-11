
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class SongArtwork extends StatelessWidget {
  final String imageUrl;
  final double size;
  final double borderRadius;

  const SongArtwork({
    super.key,
    required this.imageUrl,
    this.size = 60,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: size,
        height: size,
        color: AppColors.darkSurface,
        child: imageUrl.isEmpty
            ? const Icon(
                Icons.music_note_rounded,
                color: AppColors.lime,
                size: 30,
              )
            : Image.network(
                imageUrl,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.music_note_rounded,
                    color: AppColors.lime,
                    size: 30,
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;

                  return const Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.lime,
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

