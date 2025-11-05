import 'package:equatable/equatable.dart';
import 'track.dart';

class Album extends Equatable {
  final String id;
  final String title;
  final String artist;
  final String? artistId;
  final String? coverArt;
  final int? year;
  final List<Track>? tracks;
  final DateTime? releaseDate;

  const Album({
    required this.id,
    required this.title,
    required this.artist,
    this.artistId,
    this.coverArt,
    this.year,
    this.tracks,
    this.releaseDate,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        artist,
        artistId,
        coverArt,
        year,
        tracks,
        releaseDate,
      ];

  Album copyWith({
    String? id,
    String? title,
    String? artist,
    String? artistId,
    String? coverArt,
    int? year,
    List<Track>? tracks,
    DateTime? releaseDate,
  }) {
    return Album(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      artistId: artistId ?? this.artistId,
      coverArt: coverArt ?? this.coverArt,
      year: year ?? this.year,
      tracks: tracks ?? this.tracks,
      releaseDate: releaseDate ?? this.releaseDate,
    );
  }
}
