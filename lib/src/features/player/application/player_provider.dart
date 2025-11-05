import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../services/audio/audio_service.dart';
import '../../../data/models/track.dart';
import '../../../core/di/injection.dart';

final audioServiceProvider = Provider<AudioPlayerService>((ref) {
  return getIt<AudioPlayerService>();
});

final currentTrackProvider = StateProvider<Track?>((ref) => null);

final isPlayingProvider = StreamProvider<bool>((ref) {
  final audioService = ref.watch(audioServiceProvider);
  return audioService.playingStream;
});

final positionProvider = StreamProvider<Duration>((ref) {
  final audioService = ref.watch(audioServiceProvider);
  return audioService.positionStream;
});

final durationProvider = StreamProvider<Duration?>((ref) {
  final audioService = ref.watch(audioServiceProvider);
  return audioService.durationStream;
});

final repeatModeProvider = StateProvider<RepeatMode>((ref) => RepeatMode.off);

final isShuffledProvider = StateProvider<bool>((ref) => false);

class PlayerController {
  final AudioPlayerService _audioService;
  final Ref _ref;

  PlayerController(this._audioService, this._ref);

  Future<void> playTrack(Track track) async {
    await _audioService.setTrack(track);
    await _audioService.play();
    _ref.read(currentTrackProvider.notifier).state = track;
  }

  Future<void> playPlaylist(List<Track> tracks, {int initialIndex = 0}) async {
    await _audioService.setPlaylist(tracks, initialIndex: initialIndex);
    await _audioService.play();
    if (tracks.isNotEmpty && initialIndex < tracks.length) {
      _ref.read(currentTrackProvider.notifier).state = tracks[initialIndex];
    }
  }

  Future<void> play() async {
    await _audioService.play();
  }

  Future<void> pause() async {
    await _audioService.pause();
  }

  Future<void> skipNext() async {
    await _audioService.skipToNext();
    _ref.read(currentTrackProvider.notifier).state = _audioService.currentTrack;
  }

  Future<void> skipPrevious() async {
    await _audioService.skipToPrevious();
    _ref.read(currentTrackProvider.notifier).state = _audioService.currentTrack;
  }

  Future<void> seek(Duration position) async {
    await _audioService.seek(position);
  }

  void toggleShuffle() {
    _audioService.toggleShuffle();
    _ref.read(isShuffledProvider.notifier).state = _audioService.isShuffled;
  }

  void toggleRepeat() {
    _audioService.toggleRepeatMode();
    _ref.read(repeatModeProvider.notifier).state = _audioService.repeatMode;
  }

  void setVolume(double volume) {
    _audioService.setVolume(volume);
  }
}

final playerControllerProvider = Provider<PlayerController>((ref) {
  final audioService = ref.watch(audioServiceProvider);
  return PlayerController(audioService, ref);
});
