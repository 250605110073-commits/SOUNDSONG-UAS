
import 'package:flutter/material.dart';

import '../models/itunes_song.dart';
import '../theme/app_colors.dart';
import '../widgets/app_logo.dart';
import '../widgets/song_tile.dart';

class HomePage extends StatelessWidget {
  final List<ItunesSong> songs;
  final String selectedCategory;
  final Set<String> favoriteIds;
  final String? currentSongId;

  final ValueChanged<String> onCategorySelected;
  final ValueChanged<ItunesSong> onSongTap;
  final ValueChanged<ItunesSong> onFavoriteTap;

  const HomePage({
    super.key,
    required this.songs,
    required this.selectedCategory,
    required this.favoriteIds,
    required this.currentSongId,
    required this.onCategorySelected,
    required this.onSongTap,
    required this.onFavoriteTap,
  });

  static const List<String> categories = [
    'All',
    'Pop',
    'Rock',
    'Jazz',
    'Electronic',
    'Hip-Hop',
    'Classical',
    'Chillout',
    'Folk',
    'Reggae',
    'Ambient',
  ];

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onSurface;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppLogo(fontSize: 26),

                  const SizedBox(height: 25),

                  // DISCOVER MUSIC BANNER
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          AppColors.lime,
                          Color(0xFFA8D92A),
                          Color(0xFF8EAD18),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.lime.withValues(alpha: 0.16),
                          blurRadius: 18,
                          offset: const Offset(0, 7),
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          right: -8,
                          top: -15,
                          child: Icon(
                            Icons.graphic_eq_rounded,
                            size: 115,
                            color: Colors.black.withValues(alpha: 0.10),
                          ),
                        ),
                        Positioned(
                          right: 8,
                          bottom: -12,
                          child: Icon(
                            Icons.music_note_rounded,
                            size: 75,
                            color: Colors.black.withValues(alpha: 0.10),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 11,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                'YOUR MUSIC SPACE',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.3,
                                ),
                              ),
                            ),
                            const SizedBox(height: 15),
                            const Text(
                              'Discover Music',
                              style: TextStyle(
                                fontSize: 27,
                                fontWeight: FontWeight.w900,
                                color: Colors.black,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: 7),
                            const Text(
                              'Temukan musik yang sesuai\ndengan mood kamu.',
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.5,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF252B0D),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  const Text(
                    'Browse Categories',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 14),

                  SizedBox(
                    height: 42,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(width: 9),
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        final selected = selectedCategory == category;

                        return ChoiceChip(
                          label: Text(category),
                          selected: selected,
                          onSelected: (_) =>
                              onCategorySelected(category),
                          selectedColor: AppColors.lime,
                          labelStyle: TextStyle(
                            color: selected
                                ? Colors.black
                                : textColor,
                            fontWeight: FontWeight.w600,
                          ),
                          side: BorderSide.none,
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 28),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Popular Songs',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${songs.length} songs',
                        style: TextStyle(
                          color: textColor.withValues(alpha: 0.55),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),

          if (songs.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.music_off_rounded,
                      size: 48,
                      color: textColor.withValues(alpha: 0.35),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Belum ada lagu ditemukan',
                      style: TextStyle(
                        color: textColor.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final song = songs[index];

                    return SongTile(
                      song: song,
                      isFavorite: favoriteIds.contains(song.id),
                      isPlaying: currentSongId == song.id,
                      onTap: () => onSongTap(song),
                      onFavoriteTap: () => onFavoriteTap(song),
                    );
                  },
                  childCount: songs.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
