import 'package:flutter/material.dart';
import 'package:hawkit/Auth/auth_service.dart';
import 'package:hawkit/Screens/birthday.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart';
import 'dart:typed_data';
import 'dart:io' show File;

import 'package:supabase_flutter/supabase_flutter.dart';

class UploadDp extends StatefulWidget {
  const UploadDp({super.key});

  @override
  State<UploadDp> createState() => _UploadDpState();
}

class _UploadDpState extends State<UploadDp> {
  File? mobileImage;
  Uint8List? webImage;
  final ImagePicker _picker = ImagePicker();
  final AuthService _authService = AuthService();
  bool isUploading = false;

  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Wrap(
          children: [
            const Center(
                child: Text('Select Profile Picture',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildImageOption(
                  icon: Icons.camera_alt,
                  label: 'Camera',
                  onTap: () {
                    Navigator.pop(context);
                    _pickImage(ImageSource.camera);
                  },
                ),
                _buildImageOption(
                  icon: Icons.photo_library,
                  label: 'Gallery',
                  onTap: () {
                    Navigator.pop(context);
                    _pickImage(ImageSource.gallery);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: const Color(0xFF6C5CE7),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          const SizedBox(height: 8),
          Text(label),
        ],
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 80,
      );

      if (image != null) {
        if (kIsWeb) {
          final bytes = await image.readAsBytes();
          setState(() {
            webImage = bytes;
            mobileImage = null;
          });
        } else {
          setState(() {
            mobileImage = File(image.path);
            webImage = null;
          });
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(source == ImageSource.camera
                ? 'Profile picture captured successfully!'
                : 'Profile picture selected successfully!'),
            backgroundColor: const Color(0xFF6C5CE7),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error picking image: $e')));
    }
  }

  Future<void> _uploadAndContinue() async {
    if (mobileImage == null && webImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an image first')),
      );
      return;
    }

    setState(() => isUploading = true);

    try {
      final user = _authService.currentUser;
      if (user == null) throw Exception('User not logged in');

      final fileName = '${user.id}_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final storage = _authService.client.storage.from('avatars');

      if (kIsWeb && webImage != null) {
        await storage.uploadBinary(
          fileName,
          webImage!,
          fileOptions: const FileOptions(contentType: 'image/jpeg'),
        );
      } else if (mobileImage != null) {
        await storage.upload(
          fileName,
          mobileImage!,
          fileOptions: const FileOptions(contentType: 'image/jpeg'),
        );
      }

      final imageUrl = storage.getPublicUrl(fileName);

      // No crash if profiles table doesn’t exist — safe fallback
      await _authService.updateProfile(
        avatarUrl: imageUrl,
        gender: '',
        state: '',
        lga: '',
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Profile picture uploaded successfully!'),
          backgroundColor: Color(0xFF6C5CE7),
        ));

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const Birthday()),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Upload failed: $e')));
    } finally {
      if (mounted) setState(() => isUploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Image(image: AssetImage('images/hawkit2.png')),
        actions: const [
          Icon(Icons.help_outline),
          SizedBox(width: 10),
          Icon(Icons.notifications_outlined),
          SizedBox(width: 10),
          CircleAvatar(
            radius: 15,
            backgroundColor: Color(0xFF6C5CE7),
            child: Icon(Icons.person, color: Colors.white, size: 20),
          ),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Upload Profile Picture',
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                GestureDetector(
                  onTap: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const Birthday())),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C5CE7),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('SKIP',
                            style: TextStyle(color: Colors.white, fontSize: 11)),
                        SizedBox(width: 5),
                        Icon(Icons.arrow_forward,
                            color: Colors.white, size: 16),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Center(
              child: Container(
                padding: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: _showImagePickerOptions,
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Color(0xFF9A8CE8), Color(0xFF6C5CE7)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                        child: _buildImagePreview(),
                      ),
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton(
                      onPressed: isUploading ? null : _uploadAndContinue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6C5CE7),
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 40),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        isUploading ? 'Uploading...' : 'CONTINUE',
                        style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePreview() {
    if (webImage != null) {
      return ClipOval(child: Image.memory(webImage!, fit: BoxFit.cover));
    } else if (mobileImage != null) {
      return ClipOval(child: Image.file(mobileImage!, fit: BoxFit.cover));
    } else {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.camera_alt, color: Colors.white, size: 30),
            SizedBox(height: 8),
            Text('Click to Upload',
                style: TextStyle(color: Colors.white, fontSize: 11)),
          ],
        ),
      );
    }
  }
}
