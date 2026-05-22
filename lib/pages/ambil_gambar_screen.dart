import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AmbilGambarScreen extends StatefulWidget {
  const AmbilGambarScreen({super.key});

  @override
  State<AmbilGambarScreen> createState() => _AmbilGambarScreenState();
}

class _AmbilGambarScreenState extends State<AmbilGambarScreen> {
  File? gambar;

  Future<void> ambil(ImageSource sumber) async {
    final gambarPick = await ImagePicker().pickImage(source: sumber);
    if (gambarPick != null) {
      setState(() {
        gambar = File(gambarPick.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ambil Gambar")),
      body: Center(
        child: Column(
          children: [
            gambar != null
                ? Image.file(gambar!, height: 200, width: 200)
                : Text("Foto Gaada"),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 20,
              children: [
                ElevatedButton(
                  onPressed: () {
                    ambil(ImageSource.gallery);
                  },
                  child: Icon(Icons.add),
                ),
                ElevatedButton(
                  onPressed: () {
                    ambil(ImageSource.camera);
                  },
                  child: Icon(Icons.add_a_photo_outlined),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
