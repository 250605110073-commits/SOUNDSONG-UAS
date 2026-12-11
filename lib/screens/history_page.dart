
import 'package:flutter/material.dart';

import '../models/itunes_song.dart';
import '../widgets/song_tile.dart';

class HistoryPage extends StatelessWidget {
  final List<ItunesSong> history;
  final Set<String> favoriteIds;
  final String? currentSongId;

  final ValueChanged<ItunesSong> onSongTap;
  final ValueChanged<ItunesSong> onFavoriteTap;
  final VoidCallback onClearHistory;

  const HistoryPage({
    super.key,
    required this.history,
    required this.favoriteIds,
    required this.currentSongId,
    required this.onSongTap,
    required this.onFavoriteTap,
    required this.onClearHistory,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onSurface;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 12, 16),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Recently Played',
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (history.isNotEmpty)
                  TextButton.icon(
                    onPressed: onClearHistory,
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Clear'),
                  ),
              ],
            ),
          ),
          if (history.isEmpty)
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.history_rounded,
                      size: 58,
                      color: textColor.withValues(alpha: 0.35),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Belum ada riwayat pemutaran',
                      style: TextStyle(
                        color: textColor.withValues(alpha: 0.6),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Lagu yang kamu putar akan muncul di sini.',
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
                itemCount: history.length,
                itemBuilder: (context, index) {
                  final song = history[index];

                  return SongTile(
                    song: song,
                    isFavorite: favoriteIds.contains(song.id),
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
