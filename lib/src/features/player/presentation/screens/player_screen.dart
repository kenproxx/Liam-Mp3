import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../application/player_provider.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/formatters.dart';

class PlayerScreen extends ConsumerWidget {
  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTrack = ref.watch(currentTrackProvider);
    final isPlaying = ref.watch(isPlayingProvider).value ?? false;
    final position = ref.watch(positionProvider).value ?? Duration.zero;
    final duration = ref.watch(durationProvider).value ?? Duration.zero;
    final repeatMode = ref.watch(repeatModeProvider);
    final isShuffled = ref.watch(isShuffledProvider);
    final controller = ref.watch(playerControllerProvider);

    if (currentTrack == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(
          child: Text('No track playing'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_down),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(AppStrings.nowPlaying),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              // TODO: Show more options
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.lg),
          child: Column(
            children: [
              const Spacer(),
              
              // Album Art
              Hero(
                tag: 'track-${currentTrack.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                  child: currentTrack.albumArt != null
                      ? CachedNetworkImage(
                          imageUrl: currentTrack.albumArt!,
                          width: double.infinity,
                          height: 300,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            width: double.infinity,
                            height: 300,
                            color: AppColors.divider,
                            child: const Icon(Icons.music_note, size: 80),
                          ),
                          errorWidget: (context, url, error) => Container(
                            width: double.infinity,
                            height: 300,
                            color: AppColors.divider,
                            child: const Icon(Icons.music_note, size: 80),
                          ),
                        )
                      : Container(
                          width: double.infinity,
                          height: 300,
                          color: AppColors.divider,
                          child: const Icon(Icons.music_note, size: 80),
                        ),
                ),
              ),
              
              const SizedBox(height: AppSizes.xl),

              // Track Info
              Text(
                currentTrack.title,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSizes.sm),
              Text(
                currentTrack.artist,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                textAlign: TextAlign.center,
              ),

              const Spacer(),

              // Progress Bar
              Column(
                children: [
                  Slider(
                    value: position.inMilliseconds.toDouble(),
                    max: duration.inMilliseconds.toDouble().clamp(1.0, double.infinity),
                    onChanged: (value) {
                      controller.seek(Duration(milliseconds: value.toInt()));
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSizes.sm),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          DurationFormatter.formatDuration(position),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        Text(
                          DurationFormatter.formatDuration(duration),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSizes.lg),

              // Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    icon: Icon(
                      isShuffled ? Icons.shuffle_on_outlined : Icons.shuffle,
                      color: isShuffled ? AppColors.primary : null,
                    ),
                    iconSize: 28,
                    onPressed: () => controller.toggleShuffle(),
                  ),
                  IconButton(
                    icon: const Icon(Icons.skip_previous),
                    iconSize: 40,
                    onPressed: () => controller.skipPrevious(),
                  ),
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(
                        isPlaying ? Icons.pause : Icons.play_arrow,
                        color: Colors.white,
                      ),
                      iconSize: 32,
                      onPressed: () {
                        if (isPlaying) {
                          controller.pause();
                        } else {
                          controller.play();
                        }
                      },
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.skip_next),
                    iconSize: 40,
                    onPressed: () => controller.skipNext(),
                  ),
                  IconButton(
                    icon: Icon(
                      repeatMode == RepeatMode.off
                          ? Icons.repeat
                          : repeatMode == RepeatMode.one
                              ? Icons.repeat_one
                              : Icons.repeat_on_outlined,
                      color: repeatMode != RepeatMode.off ? AppColors.primary : null,
                    ),
                    iconSize: 28,
                    onPressed: () => controller.toggleRepeat(),
                  ),
                ],
              ),

              const SizedBox(height: AppSizes.lg),
            ],
          ),
        ),
      ),
    );
  }
}
