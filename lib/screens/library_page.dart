
import 'package:flutter/material.dart';

import '../models/itunes_song.dart';
import '../widgets/song_tile.dart';

class LibraryPage extends StatelessWidget {
  final List<ItunesSong> favorites;
  final String? currentSongId;

  final ValueChanged<ItunesSong> onSongTap;
  final ValueChanged<ItunesSong> onFavoriteTap;

  const LibraryPage({
    super.key,
    required this.favorites,
    required this.currentSongId,
    required this.onSongTap,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onSurface;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Text(
              'Your Library',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Icon(
                  Icons.favorite_rounded,
                  color: Colors.redAccent,
                ),
                const SizedBox(width: 9),
                Text(
                  'Favorite Songs',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                const Spacer(),
                Text(
                  '${favorites.length} songs',
                  style: TextStyle(
                    fontSize: 12,
                    color: textColor.withValues(alpha: 0.55),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (favorites.isEmpty)
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.favorite_border_rounded,
                      size: 58,
                      color: textColor.withValues(alpha: 0.35),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Belum ada lagu favorit',
                      style: TextStyle(
                        color: textColor.withValues(alpha: 0.6),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Tambahkan lagu ke favorit untuk menyimpannya.',
                      style: TextStyle(
                        fontSize: 12,
                        color: textColor.withValues(alpha: 0.45),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemCount: favorites.length,
                itemBuilder: (context, index) {
                  final song = favorites[index];

                  return SongTile(
                    song: song,
                    isFavorite: true,
                    isPlaying: currentSongId == song.id,
                    onTap: () => onSongTap(song),
                    onFavoriteTap: () => onFavoriteTap(song),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
