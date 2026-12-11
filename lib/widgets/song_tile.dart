
import 'package:flutter/material.dart';

import '../models/itunes_song.dart';
import '../theme/app_colors.dart';
import 'song_artwork.dart';

class SongTile extends StatelessWidget {
  final ItunesSong song;
  final bool isFavorite;
  final bool isPlaying;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;
  final VoidCallback? onMoreTap;

  const SongTile({
    super.key,
    required this.song,
    required this.isFavorite,
    required this.isPlaying,
    required this.onTap,
    required this.onFavoriteTap,
    this.onMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onSurface;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 5,
      ),
      onTap: onTap,
      leading: SongArtwork(
        imageUrl: song.artwork,
        size: 54,
      ),
      title: Text(
        song.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: isPlaying ? AppColors.lime : textColor,
        ),
      ),
      subtitle: Text(
        '${song.artist} • ${song.formattedDuration}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: isFavorite
                ? 'Hapus dari favorit'
                : 'Tambahkan ke favorit',
            onPressed: onFavoriteTap,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.redAccent : textColor,
            ),
          ),
          if (onMoreTap != null)
            IconButton(
              tooltip: 'Pilihan lainnya',
              onPressed: onMoreTap,
              icon: Icon(
                Icons.more_vert,
                color: textColor,
              ),
            ),
        ],
      ),
    );
  }
}
