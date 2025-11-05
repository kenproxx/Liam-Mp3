import 'dart:io';
import 'dart:async';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

enum DownloadStatus {
  pending,
  downloading,
  completed,
  failed,
  cancelled,
}

class DownloadTask {
  final String id;
  final String url;
  final String fileName;
  DownloadStatus status;
  double progress;
  String? localPath;
  String? error;

  DownloadTask({
    required this.id,
    required this.url,
    required this.fileName,
    this.status = DownloadStatus.pending,
    this.progress = 0.0,
    this.localPath,
    this.error,
  });
}

class DownloadService {
  final Dio _dio = Dio();
  final Map<String, DownloadTask> _tasks = {};
  final Map<String, CancelToken> _cancelTokens = {};
  final StreamController<Map<String, DownloadTask>> _tasksController =
      StreamController<Map<String, DownloadTask>>.broadcast();

  Stream<Map<String, DownloadTask>> get tasksStream => _tasksController.stream;

  Future<String> downloadFile({
    required String url,
    required String fileName,
  }) async {
    final taskId = fileName;
    
    if (_tasks.containsKey(taskId)) {
      final existingTask = _tasks[taskId]!;
      if (existingTask.status == DownloadStatus.downloading) {
        throw Exception('Download already in progress');
      }
      if (existingTask.status == DownloadStatus.completed) {
        return existingTask.localPath!;
      }
    }

    final task = DownloadTask(
      id: taskId,
      url: url,
      fileName: fileName,
      status: DownloadStatus.pending,
    );

    _tasks[taskId] = task;
    _notifyTasksChanged();

    try {
      final directory = await getApplicationDocumentsDirectory();
      final downloadsDir = Directory(path.join(directory.path, 'downloads'));
      
      if (!await downloadsDir.exists()) {
        await downloadsDir.create(recursive: true);
      }

      final filePath = path.join(downloadsDir.path, fileName);
      final cancelToken = CancelToken();
      _cancelTokens[taskId] = cancelToken;

      task.status = DownloadStatus.downloading;
      _notifyTasksChanged();

      await _dio.download(
        url,
        filePath,
        cancelToken: cancelToken,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            task.progress = received / total;
            _notifyTasksChanged();
          }
        },
      );

      task.status = DownloadStatus.completed;
      task.progress = 1.0;
      task.localPath = filePath;
      _cancelTokens.remove(taskId);
      _notifyTasksChanged();

      return filePath;
    } catch (e) {
      task.status = DownloadStatus.failed;
      task.error = e.toString();
      _cancelTokens.remove(taskId);
      _notifyTasksChanged();
      rethrow;
    }
  }

  Future<void> cancelDownload(String taskId) async {
    final cancelToken = _cancelTokens[taskId];
    if (cancelToken != null && !cancelToken.isCancelled) {
      cancelToken.cancel('Download cancelled by user');
      _cancelTokens.remove(taskId);
      
      final task = _tasks[taskId];
      if (task != null) {
        task.status = DownloadStatus.cancelled;
        _notifyTasksChanged();
      }
    }
  }

  Future<void> deleteFile(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      rethrow;
    }
  }

  DownloadTask? getTask(String taskId) {
    return _tasks[taskId];
  }

  Stream<double> getDownloadProgress(String taskId) {
    return _tasksController.stream.map((tasks) {
      final task = tasks[taskId];
      return task?.progress ?? 0.0;
    });
  }

  void _notifyTasksChanged() {
    _tasksController.add(Map.from(_tasks));
  }

  void dispose() {
    _tasksController.close();
  }
}
