import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../services/app_services.dart';
import '../widgets/loading_view.dart';
import '../widgets/primary_button.dart';
import 'expression_result_screen.dart';

class PhotoInputScreen extends StatefulWidget {
  const PhotoInputScreen({super.key, required this.services});

  final AppServices services;

  @override
  State<PhotoInputScreen> createState() => _PhotoInputScreenState();
}

class _PhotoInputScreenState extends State<PhotoInputScreen> {
  final _contextController = TextEditingController();
  final _picker = ImagePicker();
  XFile? _selectedImage;
  Uint8List? _imageBytes;
  bool _isGenerating = false;

  @override
  void dispose() {
    _contextController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1600,
      );
      if (image == null) return;
      final bytes = await image.readAsBytes();
      if (!mounted) return;
      setState(() {
        _selectedImage = image;
        _imageBytes = bytes;
      });
    } catch (_) {
      _showSnackBar('写真を選択できませんでした');
    }
  }

  Future<void> _generate() async {
    if (_selectedImage == null || _imageBytes == null) {
      _showSnackBar('まず写真を選んでください');
      return;
    }

    setState(() => _isGenerating = true);
    try {
      final result = await widget.services.expressionGenerator
          .generateExpressions(
            imagePath: _selectedImage?.path,
            imageBytes: _imageBytes,
            optionalContext: _contextController.text,
          );
      await widget.services.localStorageService.saveCards(result.cards);

      if (!mounted) return;
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) =>
              ExpressionResultScreen(result: result, services: widget.services),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      _showSnackBar('英語表現の生成に失敗しました: $error');
    } finally {
      if (mounted) {
        setState(() => _isGenerating = false);
      }
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    if (_isGenerating) {
      return const Scaffold(
        body: SafeArea(child: LoadingView(message: '写真から英語表現を作っています...')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('写真から作る')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            InkWell(
              onTap: _pickImage,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                height: 260,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFD8DEE8)),
                ),
                clipBehavior: Clip.antiAlias,
                child: _imageBytes == null
                    ? const _PhotoPlaceholder()
                    : Image.memory(_imageBytes!, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: _selectedImage == null ? '写真を選ぶ' : '写真を選び直す',
              icon: Icons.photo_library_outlined,
              isSecondary: true,
              onPressed: _pickImage,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _contextController,
              minLines: 3,
              maxLines: 5,
              textInputAction: TextInputAction.newline,
              decoration: const InputDecoration(
                labelText: '状況補足（任意）',
                hintText: '例: 友達と週末に行ったカフェ。SNSに載せたい。',
              ),
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: 'この写真で英語を作る',
              icon: Icons.auto_awesome_outlined,
              onPressed: _generate,
            ),
          ],
        ),
      ),
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.add_photo_alternate_outlined, size: 48),
          SizedBox(height: 10),
          Text('写真を選択'),
        ],
      ),
    );
  }
}
