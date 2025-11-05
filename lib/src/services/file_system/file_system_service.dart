import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

class FileSystemService {
  Future<Directory> getMusicDirectory() async {
    final appDir = await getApplicationDocumentsDirectory();
    final musicDir = Directory(path.join(appDir.path, 'music'));
    
    if (!await musicDir.exists()) {
      await musicDir.create(recursive: true);
    }
    
    return musicDir;
  }

  Future<Directory> getDownloadsDirectory() async {
    final appDir = await getApplicationDocumentsDirectory();
    final downloadsDir = Directory(path.join(appDir.path, 'downloads'));
    
    if (!await downloadsDir.exists()) {
      await downloadsDir.create(recursive: true);
    }
    
    return downloadsDir;
  }

  Future<Directory> getCacheDirectory() async {
    return await getTemporaryDirectory();
  }

  Future<List<FileSystemEntity>> listMusicFiles() async {
    final musicDir = await getMusicDirectory();
    
    if (!await musicDir.exists()) {
      return [];
    }

    final entities = musicDir.listSync(recursive: true);
    return entities.where((entity) {
      if (entity is File) {
        final ext = path.extension(entity.path).toLowerCase();
        return ['.mp3', '.m4a', '.wav', '.flac', '.aac'].contains(ext);
      }
      return false;
    }).toList();
  }

  Future<int> getCacheSize() async {
    final cacheDir = await getCacheDirectory();
    return await _getDirectorySize(cacheDir);
  }

  Future<int> _getDirectorySize(Directory directory) async {
    int size = 0;
    
    if (!await directory.exists()) {
      return 0;
    }

    await for (var entity in directory.list(recursive: true, followLinks: false)) {
      if (entity is File) {
        size += await entity.length();
      }
    }
    
    return size;
  }

  Future<void> clearCache() async {
    final cacheDir = await getCacheDirectory();
    
    if (await cacheDir.exists()) {
      await for (var entity in cacheDir.list()) {
        if (entity is File) {
          await entity.delete();
        } else if (entity is Directory) {
          await entity.delete(recursive: true);
        }
      }
    }
  }

  Future<bool> fileExists(String filePath) async {
    final file = File(filePath);
    return await file.exists();
  }

  Future<int> getFileSize(String filePath) async {
    final file = File(filePath);
    if (await file.exists()) {
      return await file.length();
    }
    return 0;
  }

  Future<void> deleteFile(String filePath) async {
    final file = File(filePath);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
