import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:video_player/video_player.dart';

class Camera extends StatefulWidget {
  const Camera({super.key});

  @override
  State<Camera> createState() => _CameraState();
}

class _CameraState extends State<Camera> {
  VideoPlayerController? _videoController;
  File? _file;
  final ImagePicker _picker = ImagePicker();
  bool _isVideo = false;

  Future<void> _pickImageFromCamera() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      _disposeVideo();
      setState(() {
        _file = File(pickedFile.path);
        _isVideo = false;
      });
    }
  }

  Future<void> _pickImageFromGallery() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      _disposeVideo();
      setState(() {
        _file = File(pickedFile.path);
        _isVideo = false;
      });
    }
  }

  Future<void> _pickVideoFromCamera() async {
    final XFile? pickedFile = await _picker.pickVideo(source: ImageSource.camera);
    if (pickedFile != null) {
      _initializeVideo(File(pickedFile.path));
    }
  }

  Future<void> _pickVideoFromGallery() async {
    final XFile? pickedFile = await _picker.pickVideo(source: ImageSource.gallery);
    if (pickedFile != null) {
      _initializeVideo(File(pickedFile.path));
    }
  }

  void _initializeVideo(File file) {
    _disposeVideo();

    _videoController = VideoPlayerController.file(file)
      ..initialize().then((_) {
        setState(() {
          _file = file;
          _isVideo = true;
        });
        _videoController!.play();
      });
  }

  void _disposeVideo() {
    if (_videoController != null) {
      _videoController!.pause();
      _videoController!.dispose();
      _videoController = null;
    }
  }

  Widget _buildFilePreview() {
    if (_file == null) {
      return const Text('No File selected');
    }

    if (_isVideo) {
      if (_videoController == null || !_videoController!.value.isInitialized) {
        return const CircularProgressIndicator();
      }

      return AspectRatio(
        aspectRatio: _videoController!.value.aspectRatio,
        child: VideoPlayer(_videoController!),
      );
    }

    return Image.file(
      _file!,
      fit: BoxFit.cover,
      width: double.infinity,
      height: 250,
    );
  }

  @override
  void dispose() {
    _disposeVideo();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Camera and Gallery Example')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                height: 250,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                alignment: Alignment.center,
                child: _buildFilePreview(),
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: _pickImageFromCamera,
                child: const Text('Pick Image from Camera'),
              ),
              ElevatedButton(
                onPressed: _pickImageFromGallery,
                child: const Text('Pick Image from Gallery'),
              ),
              ElevatedButton(
                onPressed: _pickVideoFromCamera,
                child: const Text('Pick Video from Camera'),
              ),
              ElevatedButton(
                onPressed: _pickVideoFromGallery,
                child: const Text('Pick Video from Gallery'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}