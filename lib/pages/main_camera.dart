import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:slicing_praktikum/pages/preview_camera.dart';

class MainCamera extends StatefulWidget {
  final List<CameraDescription> cameras;
  const MainCamera({super.key, required this.cameras});

  @override
  State<MainCamera> createState() => _MainCameraState();
}

class _MainCameraState extends State<MainCamera> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("main camera")),
      body: Column(children: [

        ],
      
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PreviewCamera(cameras: widget.cameras),
            ),
          );
        },
        child: Icon(Icons.camera_alt),
      ),
    );
  }
}
