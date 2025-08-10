import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  _CameraPageState createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  File? _image;
  final picker = ImagePicker();
  bool _isUploading = false;
  String? _uploadedImageUrl;

  // Pick image from camera
  Future<void> _pickImageFromCamera() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  // Pick image from gallery
  Future<void> _pickImageFromGallery() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  // Upload image to Cloudinary
  Future<void> _uploadImage() async {
    if (_image == null) return;

    setState(() {
      _isUploading = true;
    });

    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('https://api.cloudinary.com/v1_1/dihx69rfu/image/upload'),
      );

      request.files
          .add(await http.MultipartFile.fromPath('file', _image!.path));
      request.fields['upload_preset'] = 'evt36ntf';

      var response = await request.send();
      var responseData = await http.Response.fromStream(response);

      if (response.statusCode == 200) {
        var responseJson = json.decode(responseData.body);
        String imageUrl = responseJson['secure_url'];

        setState(() {
          _uploadedImageUrl = imageUrl;
        });

        // Show prompt that the image is ready for prediction
        _showImageReadyPrompt();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Image upload failed: ${responseData.body}'),
        ));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('An error occurred: $e'),
      ));
    } finally {
      setState(() {
        _isUploading = false;
      });
    }
  }

  // Show a prompt when the image is ready for prediction
  void _showImageReadyPrompt() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Image Ready'),
        content: const Text(
            'Your image has been uploaded and is ready for prediction.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  // Custom back button that navigates to the home screen
  void _navigateToHome() {
    Navigator.of(context)
        .pushReplacementNamed('/home'); // Assuming '/home' is your home route
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Camera'),
        automaticallyImplyLeading: false, // Removes the default back button
        actions: [
          TextButton(
            onPressed: _navigateToHome,
            child: const Text(
              'Aigirya',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _image != null
              ? Image.file(
                  _image!,
                  height: 200,
                )
              : const Text('No image selected'),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _pickImageFromCamera,
                icon: const Icon(Icons.camera),
                label: const Text('Image Processing'),
              ),
              const SizedBox(width: 20),
              ElevatedButton.icon(
                onPressed: _pickImageFromGallery,
                icon: const Icon(Icons.photo),
                label: const Text('Gallery'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _isUploading
              ? const Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 10),
                    Text('Uploading image...'),
                  ],
                )
              : ElevatedButton.icon(
                  onPressed: _uploadImage,
                  icon: const Icon(Icons.upload),
                  label: const Text('Upload Image'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                ),
          if (_uploadedImageUrl != null)
            Column(
              children: [
                const SizedBox(height: 20),
                const Text('Image uploaded to Cloudinary:'),
                const SizedBox(height: 10),
                SelectableText(
                  _uploadedImageUrl!,
                  style: const TextStyle(color: Colors.blue),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
