
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/itunes_song.dart';
import '../services/itunes_service.dart';
import '../theme/app_colors.dart';
import '../widgets/mini_player.dart';

import 'home_page.dart';
import 'search_page.dart';
import 'history_page.dart';
import 'library_page.dart';
import 'profile_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final ItunesService _itunesService = ItunesService();
  final AudioPlayer _player = AudioPlayer();

  static const String _favoritesKey = 'favorites';
  static const String _historyKey = 'history';

  int _selectedIndex = 0;

  bool _isLoading = false;

  String _selectedCategory = 'All';

  List<ItunesSong> _songs = [];
  List<ItunesSong> _favorites = [];
  List<ItunesSong> _history = [];

  ItunesSong? _currentSong;

  Set<String> get _favoriteIds =>
      _favorites.map((song) => song.id).toSet();

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    await _loadSavedData();
    await _fetchSongs('top hits');
  }

  @override
  void dispose() {
    unawaited(_player.dispose());
    super.dispose();
  }

  // ============================================================
  // LOCAL STORAGE
  // ============================================================

  Future<void> _loadSavedData() async {
    final preferences = await SharedPreferences.getInstance();

    final favoriteData =
        preferences.getStringList(_favoritesKey) ?? [];

    final historyData =
        preferences.getStringList(_historyKey) ?? [];

    if (!mounted) return;

    setState(() {
      _favorites = favoriteData.map((item) {
        return ItunesSong.fromSavedJson(
          jsonDecode(item) as Map<String, dynamic>,
        );
      }).toList();

      _history = historyData.map((item) {
        return ItunesSong.fromSavedJson(
          jsonDecode(item) as Map<String, dynamic>,
        );
      }).toList();
    });
  }

  Future<void> _saveFavorites() async {
    final preferences = await SharedPreferences.getInstance();

    await preferences.setStringList(
      _favoritesKey,
      _favorites.map((song) => jsonEncode(song.toJson())).toList(),
    );
  }

  Future<void> _saveHistory() async {
    final preferences = await SharedPreferences.getInstance();

    await preferences.setStringList(
      _historyKey,
      _history.map((song) => jsonEncode(song.toJson())).toList(),
    );
  }

  // ============================================================
  // ITUNES API
  // ============================================================

  Future<void> _fetchSongs(String query) async {
    if (mounted) {
      setState(() => _isLoading = true);
    }

    try {
      final result = await _itunesService.searchSongs(query);

      if (!mounted) return;

      setState(() {
        _songs = result;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() => _isLoading = false);

      _showMessage('Gagal mengambil lagu dari iTunes.');
    }
  }

  Future<void> _selectCategory(String category) async {
    setState(() {
      _selectedCategory = category;
    });

    if (category == 'All') {
      await _fetchSongs('top hits');
    } else {
      await _fetchSongs(category);
    }
  }

  // ============================================================
  // FAVORITES
  // ============================================================

  Future<void> _toggleFavorite(ItunesSong song) async {
    final exists = _favoriteIds.contains(song.id);

    setState(() {
      if (exists) {
        _favorites.removeWhere((item) => item.id == song.id);
      } else {
        _favorites.insert(0, song);
      }
    });

    await _saveFavorites();

    _showMessage(
      exists
          ? 'Lagu dihapus dari favorit.'
          : 'Lagu ditambahkan ke favorit.',
    );
  }

  // ============================================================
  // HISTORY
  // ============================================================

  Future<void> _addToHistory(ItunesSong song) async {
    setState(() {
      _history.removeWhere((item) => item.id == song.id);
      _history.insert(0, song);

      if (_history.length > 50) {
        _history = _history.take(50).toList();
      }
    });

    await _saveHistory();
  }

  Future<void> _clearHistory() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Riwayat'),
        content: const Text(
          'Apakah kamu yakin ingin menghapus semua riwayat pemutaran?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() {
      _history.clear();
    });

    await _saveHistory();

    _showMessage('Riwayat berhasil dihapus.');
  }

  // ============================================================
  // MUSIC PLAYER
  // ============================================================

  Future<void> _playSong(ItunesSong song) async {
    final preview = song.previewUrl;

    if (preview == null || preview.isEmpty) {
      _showMessage('Preview lagu tidak tersedia.');
      return;
    }

    try {
      await _player.setAudioSource(
        AudioSource.uri(
          Uri.parse(preview),
          tag: MediaItem(
            id: song.id,
            title: song.title,
            artist: song.artist,
            album: song.album,
            artUri: Uri.tryParse(song.artwork),
          ),
        ),
      );

      if (!mounted) return;

      setState(() {
        _currentSong = song;
      });

      await _addToHistory(song);

      unawaited(_player.play());
    } catch (e) {
      _showMessage('Tidak dapat memutar lagu.');
    }
  }

  Future<void> _togglePlayPause() async {
    if (_player.playing) {
      await _player.pause();
    } else {
      unawaited(_player.play());
    }
  }

  // ============================================================
  // HELPERS
  // ============================================================

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ============================================================
  // PAGE CONTENT
  // ============================================================

  Widget _buildPage() {
    switch (_selectedIndex) {
      case 0:
        return HomePage(
          songs: _songs,
          selectedCategory: _selectedCategory,
          favoriteIds: _favoriteIds,
          currentSongId: _currentSong?.id,
          onCategorySelected: _selectCategory,
          onSongTap: _playSong,
          onFavoriteTap: _toggleFavorite,
        );

      case 1:
        return SearchPage(
          songs: _songs,
          favoriteIds: _favoriteIds,
          currentSongId: _currentSong?.id,
          onSearch: (query) {
            if (query.trim().isNotEmpty) {
              _fetchSongs(query);
            }
          },
          onSongTap: _playSong,
          onFavoriteTap: _toggleFavorite,
        );

      case 2:
        return HistoryPage(
          history: _history,
          favoriteIds: _favoriteIds,
          currentSongId: _currentSong?.id,
          onSongTap: _playSong,
          onFavoriteTap: _toggleFavorite,
          onClearHistory: _clearHistory,
        );

      case 3:
        return LibraryPage(
          favorites: _favorites,
          currentSongId: _currentSong?.id,
          onSongTap: _playSong,
          onFavoriteTap: _toggleFavorite,
        );

      case 4:
        return const ProfilePage();

      default:
        return const SizedBox.shrink();
    }
  }

  // ============================================================
  // MINI PLAYER
  // ============================================================

  Widget _buildMiniPlayer() {
    final song = _currentSong;

    if (song == null) {
      return const SizedBox.shrink();
    }

    return StreamBuilder<PlayerState>(
      stream: _player.playerStateStream,
      builder: (context, playerSnapshot) {
        final isPlaying =
            playerSnapshot.data?.playing ?? _player.playing;

        return StreamBuilder<Duration>(
          stream: _player.positionStream,
          initialData: _player.position,
          builder: (context, positionSnapshot) {
            return StreamBuilder<Duration?>(
              stream: _player.durationStream,
              initialData: _player.duration,
              builder: (context, durationSnapshot) {
                return MiniPlayer(
                  song: song,
                  isPlaying: isPlaying,
                  position: positionSnapshot.data ?? Duration.zero,
                  duration: durationSnapshot.data ??
                      Duration(milliseconds: song.durationMs),
                  onPlayPause: _togglePlayPause,
                  onTap: () {
                    _showMessage(
                      'Sedang memutar ${song.title}',
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  // ============================================================
  // MAIN BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: _buildPage(),
          ),

          if (_isLoading)
            const LinearProgressIndicator(
              minHeight: 2,
              color: AppColors.lime,
            ),

          _buildMiniPlayer(),
        ],
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });

          if (index == 1) {
            _fetchSongs('music');
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_rounded),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_rounded),
            label: 'History',
          ),
          NavigationDestination(
            icon: Icon(Icons.library_music_outlined),
            selectedIcon: Icon(Icons.library_music_rounded),
            label: 'Library',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
