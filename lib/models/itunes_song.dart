
class ItunesSong {
  final String id;
  final String title;
  final String artist;
  final String album;
  final String artwork;
  final String? previewUrl;
  final String genre;
  final String releaseDate;
  final int durationMs;
  final String? trackUrl;

  const ItunesSong({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.artwork,
    required this.previewUrl,
    required this.genre,
    required this.releaseDate,
    required this.durationMs,
    required this.trackUrl,
  });

  factory ItunesSong.fromJson(Map<String, dynamic> json) {
    final artwork100 = (json['artworkUrl100'] ?? '').toString();
    final artwork = artwork100.isEmpty
        ? ''
        : artwork100.replaceAll('100x100bb', '600x600bb');

    return ItunesSong(
      id: (json['trackId'] ?? '').toString(),
      title: (json['trackName'] ?? 'Unknown Song').toString(),
      artist: (json['artistName'] ?? 'Unknown Artist').toString(),
      album: (json['collectionName'] ?? 'Unknown Album').toString(),
      artwork: artwork,
      previewUrl: json['previewUrl']?.toString(),
      genre: (json['primaryGenreName'] ?? 'Music').toString(),
      releaseDate: (json['releaseDate'] ?? '').toString(),
      durationMs: (json['trackTimeMillis'] as num?)?.toInt() ?? 0,
      trackUrl: json['trackViewUrl']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'trackId': id,
        'trackName': title,
        'artistName': artist,
        'collectionName': album,
        'artworkUrl100': artwork,
        'previewUrl': previewUrl,
        'primaryGenreName': genre,
        'releaseDate': releaseDate,
        'trackTimeMillis': durationMs,
        'trackViewUrl': trackUrl,
      };

  factory ItunesSong.fromSavedJson(Map<String, dynamic> json) =>
      ItunesSong.fromJson(json);

  String get formattedDuration {
    if (durationMs <= 0) return '--:--';

    final seconds = durationMs ~/ 1000;
    return '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
  }
}
