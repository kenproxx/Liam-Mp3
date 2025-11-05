import 'package:equatable/equatable.dart';

class Artist extends Equatable {
  final String id;
  final String name;
  final String? bio;
  final String? imageUrl;
  final int? albumCount;
  final int? trackCount;

  const Artist({
    required this.id,
    required this.name,
    this.bio,
    this.imageUrl,
    this.albumCount,
    this.trackCount,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        bio,
        imageUrl,
        albumCount,
        trackCount,
      ];

  Artist copyWith({
    String? id,
    String? name,
    String? bio,
    String? imageUrl,
    int? albumCount,
    int? trackCount,
  }) {
    return Artist(
      id: id ?? this.id,
      name: name ?? this.name,
      bio: bio ?? this.bio,
      imageUrl: imageUrl ?? this.imageUrl,
      albumCount: albumCount ?? this.albumCount,
      trackCount: trackCount ?? this.trackCount,
    );
  }
}
