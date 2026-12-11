
import 'package:flutter/material.dart';

import '../models/itunes_song.dart';
import '../widgets/song_tile.dart';

class SearchPage extends StatefulWidget {
  final List<ItunesSong> songs;
  final Set<String> favoriteIds;
  final String? currentSongId;

  final ValueChanged<String> onSearch;
  final ValueChanged<ItunesSong> onSongTap;
  final ValueChanged<ItunesSong> onFavoriteTap;

  const SearchPage({
    super.key,
    required this.songs,
    required this.favoriteIds,
    required this.currentSongId,
    required this.onSearch,
    required this.onSongTap,
    required this.onFavoriteTap,
  });

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController =
      TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onSurface;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Text(
              'Search Music',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onSubmitted: widget.onSearch,
              decoration: InputDecoration(
                hintText: 'Cari judul lagu atau artis...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  onPressed: () {
                    _searchController.clear();
                    widget.onSearch('');
                  },
                  icon: const Icon(Icons.close),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Search Results (${widget.songs.length})',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: widget.songs.isEmpty
                ? Center(
                    child: Text(
                      'Cari lagu favoritmu di sini',
                      style: TextStyle(
                        color: textColor.withValues(alpha: 0.55),
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    itemCount: widget.songs.length,
                    itemBuilder: (context, index) {
                      final song = widget.songs[index];

                      return SongTile(
                        song: song,
                        isFavorite:
                            widget.favoriteIds.contains(song.id),
                        isPlaying: widget.currentSongId == song.id,
                        onTap: () => widget.onSongTap(song),
                        onFavoriteTap: () =>
                            widget.onFavoriteTap(song),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
