import 'package:equatable/equatable.dart';

class Track extends Equatable {
  final String id;
  final String title;
  final String artist;
  final String? artistId;
  final String? album;
  final String? albumId;
  final String? albumArt;
  final Duration duration;
  final String? streamUrl;
  final String? localPath;
  final bool isDownloaded;
  final bool isFavorite;
  final DateTime? addedAt;

  const Track({
    required this.id,
    required this.title,
    required this.artist,
    this.artistId,
    this.album,
    this.albumId,
    this.albumArt,
    required this.duration,
    this.streamUrl,
    this.localPath,
    this.isDownloaded = false,
    this.isFavorite = false,
    this.addedAt,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        artist,
        artistId,
        album,
        albumId,
        albumArt,
        duration,
        streamUrl,
        localPath,
        isDownloaded,
        isFavorite,
        addedAt,
      ];

  Track copyWith({
    String? id,
    String? title,
    String? artist,
    String? artistId,
    String? album,
    String? albumId,
    String? albumArt,
    Duration? duration,
    String? streamUrl,
    String? localPath,
    bool? isDownloaded,
    bool? isFavorite,
    DateTime? addedAt,
  }) {
    return Track(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      artistId: artistId ?? this.artistId,
      album: album ?? this.album,
      albumId: albumId ?? this.albumId,
      albumArt: albumArt ?? this.albumArt,
      duration: duration ?? this.duration,
      streamUrl: streamUrl ?? this.streamUrl,
      localPath: localPath ?? this.localPath,
      isDownloaded: isDownloaded ?? this.isDownloaded,
      isFavorite: isFavorite ?? this.isFavorite,
      addedAt: addedAt ?? this.addedAt,
    );
  }
}
