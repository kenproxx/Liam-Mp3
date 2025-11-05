import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.library),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text('Favorites'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: Navigate to favorites
            },
          ),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text(AppStrings.recentlyPlayed),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: Navigate to recently played
            },
          ),
          ListTile(
            leading: const Icon(Icons.playlist_play),
            title: const Text(AppStrings.myPlaylists),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: Navigate to playlists
            },
          ),
          ListTile(
            leading: const Icon(Icons.album),
            title: const Text(AppStrings.albums),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: Navigate to albums
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text(AppStrings.artists),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: Navigate to artists
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // TODO: Create new playlist
        },
        icon: const Icon(Icons.add),
        label: const Text(AppStrings.createPlaylist),
      ),
    );
  }
}
