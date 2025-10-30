// lib/providers/gallery_provider.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/storage_service.dart';

class GalleryProvider with ChangeNotifier {
  final StorageService _storageService = StorageService();
  List<File> _images = [];
  bool _isLoading = false;

  List<File> get images => _images;
  bool get isLoading => _isLoading;

  GalleryProvider() {
    loadGallery();
  }

  Future<void> loadGallery() async {
    _isLoading = true;
    notifyListeners();

    _images = await _storageService.loadImages();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> takePicture() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      final newImage = File(pickedFile.path);
      final savedImage = await _storageService.saveImage(newImage);
      _images.insert(0, savedImage);
      notifyListeners();
    }
  }

  Future<void> pickImageFromGallery() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      final newImage = File(pickedFile.path);
      final savedImage = await _storageService.saveImage(newImage);
      _images.insert(0, savedImage);
      notifyListeners();
    }
  }

  Future<void> deleteImage(File imageFile) async {
    await _storageService.deleteImage(imageFile.path);
    _images.remove(imageFile);
    notifyListeners();
  }
}