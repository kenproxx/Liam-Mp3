import '../models/track.dart';

class TrackDto {
  final String id;
  final String title;
  final String artist;
  final String? artistId;
  final String? album;
  final String? albumId;
  final String? albumArt;
  final int durationSeconds;
  final String? streamUrl;

  const TrackDto({
    required this.id,
    required this.title,
    required this.artist,
    this.artistId,
    this.album,
    this.albumId,
    this.albumArt,
    required this.durationSeconds,
    this.streamUrl,
  });

  factory TrackDto.fromJson(Map<String, dynamic> json) {
    return TrackDto(
      id: json['id'] as String,
      title: json['title'] as String,
      artist: json['artist'] as String,
      artistId: json['artistId'] as String?,
      album: json['album'] as String?,
      albumId: json['albumId'] as String?,
      albumArt: json['albumArt'] as String?,
      durationSeconds: json['durationSeconds'] as int,
      streamUrl: json['streamUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'artist': artist,
      'artistId': artistId,
      'album': album,
      'albumId': albumId,
      'albumArt': albumArt,
      'durationSeconds': durationSeconds,
      'streamUrl': streamUrl,
    };
  }

  Track toModel() {
    return Track(
      id: id,
      title: title,
      artist: artist,
      artistId: artistId,
      album: album,
      albumId: albumId,
      albumArt: albumArt,
      duration: Duration(seconds: durationSeconds),
      streamUrl: streamUrl,
    );
  }

  static TrackDto fromModel(Track track) {
    return TrackDto(
      id: track.id,
      title: track.title,
      artist: track.artist,
      artistId: track.artistId,
      album: track.album,
      albumId: track.albumId,
      albumArt: track.albumArt,
      durationSeconds: track.duration.inSeconds,
      streamUrl: track.streamUrl,
    );
  }
}
