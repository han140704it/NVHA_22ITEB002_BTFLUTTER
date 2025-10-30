// lib/services/storage_service.dart

import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class StorageService {
  static const String _folderName = 'flutter_gallery_app';

  Future<String> _getLocalStoragePath() async {
    final directory = await getApplicationDocumentsDirectory();
    final path = p.join(directory.path, _folderName);
    final folder = Directory(path);
    if (!await folder.exists()) {
      await folder.create(recursive: true);
    }
    return path;
  }

  Future<File> saveImage(File imageFile) async {
    final path = await _getLocalStoragePath();
    final fileName = DateTime.now().millisecondsSinceEpoch.toString() + p.extension(imageFile.path);
    final newPath = p.join(path, fileName);
    final savedImage = await imageFile.copy(newPath);
    return savedImage;
  }

  Future<List<File>> loadImages() async {
    try {
      final path = await _getLocalStoragePath();
      final directory = Directory(path);
      final files = directory.listSync().whereType<File>().toList();
      files.sort((a, b) => b.lastModifiedSync().compareTo(a.lastModifiedSync()));
      return files;
    } catch (e) {
      return [];
    }
  }

  Future<void> deleteImage(String filePath) async {
    final file = File(filePath);
    if (await file.exists()) {
      await file.delete();
    }
  }
}