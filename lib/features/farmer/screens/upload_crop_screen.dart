import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/colors/app_colors.dart';
import '../../../providers/auth_provider.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_card.dart';

/// Screen for farmers to upload crops and manage inventory.
class UploadCropScreen extends ConsumerStatefulWidget {
  const UploadCropScreen({super.key});

  @override
  ConsumerState<UploadCropScreen> createState() => _UploadCropScreenState();
}

class _UploadCropScreenState extends ConsumerState<UploadCropScreen> {
  final _nameController = TextEditingController();
  final _varietyController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  File? _imageFile;
  Position? _position;
  String? _message;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _varietyController.dispose();
    _priceController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  Future<void> _captureLocation() async {
    final permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      await Geolocator.requestPermission();
    }
    final position = await Geolocator.getCurrentPosition();
    setState(() {
      _position = position;
    });
  }

  Future<void> _pickImage(ImageSource source) async {
    final picked = await _picker.pickImage(source: source, imageQuality: 70);
    if (picked == null) {
      return;
    }
    setState(() {
      _imageFile = File(picked.path);
    });
  }

  Future<void> _submit() async {
    setState(() {
      _isLoading = true;
      _message = null;
    });

    try {
      final apiService = ref.read(apiServiceProvider);
      final payload = {
        'name': _nameController.text.trim(),
        'variety': _varietyController.text.trim(),
        'pricePerKg': double.parse(_priceController.text),
        'quantityAvailable': double.parse(_quantityController.text),
        'farmerId': 'demo-farmer',
        'imageUrl': _imageFile != null ? _imageFile!.path : '',
        'latitude': _position?.latitude,
        'longitude': _position?.longitude,
        'qualityScore': 88,
        'diseaseDetected': 'none',
        'estimatedMarketPrice': double.parse(_priceController.text) * 1.1,
        'recommendation': 'Premium listing recommended for this crop with early harvest timing.',
      };
      final response = await apiService.uploadCrop(payload);
      setState(() {
        _message = response['success'] == true ? 'Crop uploaded and analyzed successfully.' : 'Upload completed.';
      });
    } catch (e) {
      setState(() {
        _message = 'Upload failed: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Crop'), backgroundColor: AppColors.primary),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const SectionCard(child: Text('Add new crop listings with price, quantity, and harvest details.')),
            const SizedBox(height: 16),
            TextFormField(controller: _nameController, decoration: const InputDecoration(labelText: 'Crop name')),
            const SizedBox(height: 12),
            TextFormField(controller: _varietyController, decoration: const InputDecoration(labelText: 'Variety')),
            const SizedBox(height: 12),
            TextFormField(controller: _priceController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Price per kg')),
            const SizedBox(height: 12),
            TextFormField(controller: _quantityController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Quantity available')),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: OutlinedButton.icon(icon: const Icon(Icons.camera_alt), label: const Text('Camera'), onPressed: () => _pickImage(ImageSource.camera))),
                const SizedBox(width: 12),
                Expanded(child: OutlinedButton.icon(icon: const Icon(Icons.photo), label: const Text('Gallery'), onPressed: () => _pickImage(ImageSource.gallery))),
              ],
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(icon: const Icon(Icons.location_on), label: const Text('Capture GPS'), onPressed: _captureLocation),
            const SizedBox(height: 8),
            if (_position != null)
              Text('GPS: ${_position!.latitude.toStringAsFixed(5)}, ${_position!.longitude.toStringAsFixed(5)}'),
            const SizedBox(height: 12),
            if (_imageFile != null)
              Image.file(_imageFile!, height: 180, fit: BoxFit.cover),
            const SizedBox(height: 16),
            if (_message != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(_message!, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
              ),
            PrimaryButton(
              text: _isLoading ? 'Uploading...' : 'Upload Crop',
              onPressed: _isLoading ? null : _submit,
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () async {
                final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=${_position?.latitude ?? 0},${_position?.longitude ?? 0}');
                await launchUrl(url, mode: LaunchMode.externalApplication);
              },
              child: const Text('Open Google Maps'),
            ),
          ],
        ),
      ),
    );
  }
}
