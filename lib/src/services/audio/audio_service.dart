import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import '../../data/models/track.dart';
import 'dart:async';

enum RepeatMode {
  off,
  all,
  one,
}

class AudioPlayerService {
  final AudioPlayer _audioPlayer = AudioPlayer();
  
  List<Track> _playlist = [];
  int _currentIndex = 0;
  bool _isShuffled = false;
  RepeatMode _repeatMode = RepeatMode.off;

  // Getters
  AudioPlayer get player => _audioPlayer;
  List<Track> get playlist => _playlist;
  int get currentIndex => _currentIndex;
  Track? get currentTrack => _playlist.isNotEmpty && _currentIndex < _playlist.length 
      ? _playlist[_currentIndex] 
      : null;
  bool get isShuffled => _isShuffled;
  RepeatMode get repeatMode => _repeatMode;

  // Streams
  Stream<Duration> get positionStream => _audioPlayer.positionStream;
  Stream<Duration?> get durationStream => _audioPlayer.durationStream;
  Stream<PlayerState> get playerStateStream => _audioPlayer.playerStateStream;
  Stream<bool> get playingStream => _audioPlayer.playingStream;
  Stream<ProcessingState> get processingStateStream => _audioPlayer.processingStateStream;

  AudioPlayerService() {
    _setupPlayerListeners();
  }

  void _setupPlayerListeners() {
    _audioPlayer.processingStateStream.listen((state) {
      if (state == ProcessingState.completed) {
        _handleTrackCompletion();
      }
    });
  }

  Future<void> _handleTrackCompletion() async {
    switch (_repeatMode) {
      case RepeatMode.one:
        await seek(Duration.zero);
        await play();
        break;
      case RepeatMode.all:
        await skipToNext();
        break;
      case RepeatMode.off:
        if (_currentIndex < _playlist.length - 1) {
          await skipToNext();
        } else {
          await stop();
        }
        break;
    }
  }

  Future<void> setTrack(Track track) async {
    _playlist = [track];
    _currentIndex = 0;
    await _loadCurrentTrack();
  }

  Future<void> setPlaylist(List<Track> tracks, {int initialIndex = 0}) async {
    _playlist = tracks;
    _currentIndex = initialIndex;
    await _loadCurrentTrack();
  }

  Future<void> _loadCurrentTrack() async {
    if (_playlist.isEmpty || _currentIndex >= _playlist.length) return;

    final track = _playlist[_currentIndex];
    final audioSource = track.localPath != null
        ? AudioSource.file(
            track.localPath!,
            tag: MediaItem(
              id: track.id,
              title: track.title,
              artist: track.artist,
              album: track.album,
              artUri: track.albumArt != null ? Uri.parse(track.albumArt!) : null,
              duration: track.duration,
            ),
          )
        : AudioSource.uri(
            Uri.parse(track.streamUrl ?? ''),
            tag: MediaItem(
              id: track.id,
              title: track.title,
              artist: track.artist,
              album: track.album,
              artUri: track.albumArt != null ? Uri.parse(track.albumArt!) : null,
              duration: track.duration,
            ),
          );

    await _audioPlayer.setAudioSource(audioSource);
  }

  Future<void> play() async {
    await _audioPlayer.play();
  }

  Future<void> pause() async {
    await _audioPlayer.pause();
  }

  Future<void> stop() async {
    await _audioPlayer.stop();
  }

  Future<void> seek(Duration position) async {
    await _audioPlayer.seek(position);
  }

  Future<void> skipToNext() async {
    if (_playlist.isEmpty) return;

    if (_currentIndex < _playlist.length - 1) {
      _currentIndex++;
      await _loadCurrentTrack();
      await play();
    } else if (_repeatMode == RepeatMode.all) {
      _currentIndex = 0;
      await _loadCurrentTrack();
      await play();
    }
  }

  Future<void> skipToPrevious() async {
    if (_playlist.isEmpty) return;

    if (_currentIndex > 0) {
      _currentIndex--;
      await _loadCurrentTrack();
      await play();
    } else if (_repeatMode == RepeatMode.all) {
      _currentIndex = _playlist.length - 1;
      await _loadCurrentTrack();
      await play();
    }
  }

  Future<void> skipToIndex(int index) async {
    if (index >= 0 && index < _playlist.length) {
      _currentIndex = index;
      await _loadCurrentTrack();
      await play();
    }
  }

  void toggleShuffle() {
    _isShuffled = !_isShuffled;
    if (_isShuffled) {
      _playlist.shuffle();
      _currentIndex = 0;
    }
  }

  void setRepeatMode(RepeatMode mode) {
    _repeatMode = mode;
  }

  void toggleRepeatMode() {
    switch (_repeatMode) {
      case RepeatMode.off:
        _repeatMode = RepeatMode.all;
        break;
      case RepeatMode.all:
        _repeatMode = RepeatMode.one;
        break;
      case RepeatMode.one:
        _repeatMode = RepeatMode.off;
        break;
    }
  }

  Future<void> setVolume(double volume) async {
    await _audioPlayer.setVolume(volume.clamp(0.0, 1.0));
  }

  Future<void> setSpeed(double speed) async {
    await _audioPlayer.setSpeed(speed.clamp(0.5, 2.0));
  }

  void addToQueue(Track track) {
    _playlist.add(track);
  }

  void removeFromQueue(int index) {
    if (index >= 0 && index < _playlist.length && index != _currentIndex) {
      _playlist.removeAt(index);
      if (index < _currentIndex) {
        _currentIndex--;
      }
    }
  }

  void clearQueue() {
    _playlist.clear();
    _currentIndex = 0;
  }

  void dispose() {
    _audioPlayer.dispose();
  }
}
