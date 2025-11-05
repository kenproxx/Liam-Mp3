import 'package:equatable/equatable.dart';
import 'track.dart';

class Playlist extends Equatable {
  final String id;
  final String name;
  final String? description;
  final String? coverArt;
  final List<Track> tracks;
  final String? ownerId;
  final bool isPublic;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const Playlist({
    required this.id,
    required this.name,
    this.description,
    this.coverArt,
    required this.tracks,
    this.ownerId,
    this.isPublic = false,
    required this.createdAt,
    this.updatedAt,
  });

  int get trackCount => tracks.length;

  Duration get totalDuration {
    return tracks.fold(
      Duration.zero,
      (total, track) => total + track.duration,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        coverArt,
        tracks,
        ownerId,
        isPublic,
        createdAt,
        updatedAt,
      ];

  Playlist copyWith({
    String? id,
    String? name,
    String? description,
    String? coverArt,
    List<Track>? tracks,
    String? ownerId,
    bool? isPublic,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Playlist(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      coverArt: coverArt ?? this.coverArt,
      tracks: tracks ?? this.tracks,
      ownerId: ownerId ?? this.ownerId,
      isPublic: isPublic ?? this.isPublic,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
