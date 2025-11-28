import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  final TextEditingController descriptionController = TextEditingController();
  File? selectedImage;

  Future pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        selectedImage = File(picked.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f5f2),

      appBar: AppBar(
        backgroundColor: const Color(0xff1e9f6e),
        title: const Text(
          "Buat Postingan",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Deskripsi:", style: TextStyle(fontSize: 16)),
            const SizedBox(height: 10),

            // TEXTFIELD
            TextField(
              controller: descriptionController,
              maxLines: 5,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: "Ceritakan tentang tanamanmu...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // BUTTON PILIH GAMBAR
            Center(
              child: ElevatedButton.icon(
                onPressed: pickImage,
                icon: const Icon(Icons.photo_library),
                label: const Text("Pilih Gambar"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff1e9f6e),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // PREVIEW GAMBAR
            if (selectedImage != null)
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.file(
                    selectedImage!,
                    height: 200,
                  ),
                ),
              ),

            const SizedBox(height: 25),

            // BUTTON KIRIM POST
            Center(
              child: ElevatedButton(
                onPressed: () {
                  if (descriptionController.text.isEmpty &&
                      selectedImage == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Isi deskripsi atau pilih gambar!"),
                      ),
                    );
                    return;
                  }

                  // KIRIM DATA BALIK KE COMMUNITY PAGE
                  Navigator.pop(context, {
                    "description": descriptionController.text,
                    "imageFile": selectedImage,
                    "name": "Kamu",
                    "time": "Baru saja",
                    "likes": 0,
                    "comments": 0,
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff1e9f6e),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  "Kirim Postingan",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
