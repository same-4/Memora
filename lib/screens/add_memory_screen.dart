import 'dart:io';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../models/memory_model.dart';
import '../providers/memory_provider.dart';
import '../services/location_service.dart';
import 'gallery_screen.dart';

class AddMemoryScreen extends StatefulWidget {
  const AddMemoryScreen({super.key});

  @override
  State<AddMemoryScreen> createState() =>
      _AddMemoryScreenState();
}

class _AddMemoryScreenState
    extends State<AddMemoryScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final locationController = TextEditingController();
  final peopleController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  File? selectedImage;
  Uint8List? selectedImageBytes;
  bool isLoading = false;

  Future<void> pickImage(ImageSource source) async {
    final image = await ImagePicker().pickImage(
      source: source,
      imageQuality: 80,
    );

    if (image == null) return;

    if (kIsWeb) {
      final bytes = await image.readAsBytes();

      setState(() {
        selectedImageBytes = bytes;
        selectedImage = null;
      });
    } else {
      setState(() {
        selectedImage = File(image.path);
        selectedImageBytes = null;
      });
    }
  }

  Future<void> selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

Future<void> saveMemory() async {
    if ((selectedImage == null && selectedImageBytes == null) ||
      titleController.text.trim().isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Please select an image and enter a title",
        ),
      ),
    );
    return;
  }

  setState(() {
    isLoading = true;
  });

  try {
    final id = const Uuid().v4();

   String imageUrl;

    if (kIsWeb) {
      // store small base64 payload for web preview and display
      imageUrl = 'base64:' + base64Encode(selectedImageBytes!);
    } else {
      imageUrl = selectedImage!.path;
    }

    print("IMAGE URL: $imageUrl");

    final location =
        await LocationService().getLocation();

    final memory = MemoryModel(
      memoryId: id,
      userId:
          FirebaseAuth.instance.currentUser!.uid,
      title: titleController.text.trim(),
      description:
          descriptionController.text.trim(),
      location:
          locationController.text.trim().isEmpty
              ? location["location"]
              : locationController.text.trim(),
      people: peopleController.text.trim(),
      latitude: location["latitude"],
      longitude: location["longitude"],
      date: selectedDate,
      imageUrl: imageUrl,
    );
    await Provider.of<MemoryProvider>(
      context,
      listen: false,
    ).addMemory(memory);
    if (mounted) {
      setState(() {
        isLoading = false;
      });
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const GalleryScreen(),
        ),
      );
    }
  } catch (e) {
    print(e);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          e.toString(),
        ),
      ),
    );
  } finally {
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Memory")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  builder: (_) => SafeArea(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          leading:
                              const Icon(Icons.photo),
                          title: const Text("Gallery"),
                          onTap: () {
                            Navigator.pop(context);
                            pickImage(ImageSource.gallery);
                          },
                        ),
                        ListTile(
                          leading:
                              const Icon(Icons.camera_alt),
                          title: const Text("Camera"),
                          onTap: () {
                            Navigator.pop(context);
                            pickImage(ImageSource.camera);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },

              child: Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: selectedImageBytes != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.memory(
                          selectedImageBytes!,
                          fit: BoxFit.cover,
                        ),
                      )
                    : selectedImage == null
                        ? const Center(
                            child: Icon(
                              Icons.add_a_photo,
                              size: 60,
                            ),
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.file(
                              selectedImage!,
                              fit: BoxFit.cover,
                            ),
                          ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: titleController,
              decoration:
                  const InputDecoration(labelText: "Title"),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: locationController,
              decoration:
                  const InputDecoration(labelText: "Location"),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: peopleController,
              decoration:
                  const InputDecoration(labelText: "People"),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: descriptionController,
              maxLines: 4,
              decoration:
                  const InputDecoration(labelText: "Description"),
            ),

            const SizedBox(height: 15),

            ListTile(
              leading:
                  const Icon(Icons.calendar_month),
              title: Text(
                "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
              ),
              onTap: selectDate,
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed:
                    isLoading ? null : saveMemory,
                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text("Save Memory"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}