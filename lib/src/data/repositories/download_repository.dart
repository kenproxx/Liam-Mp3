import '../../services/download/download_service.dart';
import '../sources/local/local_storage.dart';
import '../models/track.dart';

class DownloadRepository {
  final DownloadService _downloadService;
  final LocalStorage _localStorage;

  DownloadRepository({
    required DownloadService downloadService,
    required LocalStorage localStorage,
  })  : _downloadService = downloadService,
        _localStorage = localStorage;

  Future<void> downloadTrack(Track track) async {
    if (track.streamUrl == null) {
      throw Exception('Track has no stream URL');
    }

    try {
      final localPath = await _downloadService.downloadFile(
        url: track.streamUrl!,
        fileName: '${track.id}.mp3',
      );

      await _localStorage.saveDownloadedTrack(track.id, localPath);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteDownload(String trackId) async {
    try {
      final localPath = _localStorage.getDownloadedTrackPath(trackId);
      if (localPath != null) {
        await _downloadService.deleteFile(localPath);
        await _localStorage.removeDownloadedTrack(trackId);
      }
    } catch (e) {
      rethrow;
    }
  }

  Map<String, String> getDownloadedTracks() {
    return _localStorage.getDownloadedTracks();
  }

  bool isTrackDownloaded(String trackId) {
    return _localStorage.getDownloadedTrackPath(trackId) != null;
  }

  String? getTrackLocalPath(String trackId) {
    return _localStorage.getDownloadedTrackPath(trackId);
  }

  Stream<double> getDownloadProgress(String trackId) {
    return _downloadService.getDownloadProgress(trackId);
  }
}
