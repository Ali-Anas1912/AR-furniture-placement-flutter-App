import 'dart:ui' as ui;  // Keep dart:ui aliased as ui for image handling
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:ar_flutter_plugin/ar_flutter_plugin.dart';
import 'package:ar_flutter_plugin/models/ar_node.dart';
import 'package:ar_flutter_plugin/managers/ar_session_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_object_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_anchor_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_location_manager.dart';
import 'package:ar_flutter_plugin/datatypes/node_types.dart';  // Added import for NodeType
import 'package:vector_math/vector_math_64.dart' as vm;  // Alias for vector_math
import 'dart:typed_data';
import 'view_space_screen.dart';  // Importing ViewSpaceScreen
import 'package:flutter/rendering.dart';  // Add this import

class ARViewScreen extends StatefulWidget {
  final Map<String, dynamic> model;

  ARViewScreen({required this.model});

  @override
  _ARViewScreenState createState() => _ARViewScreenState();
}

class _ARViewScreenState extends State<ARViewScreen> {
  late ARSessionManager arSessionManager;
  late ARObjectManager arObjectManager;
  ARNode? node;
  final GlobalKey _repaintKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _requestPermissions();
  }

  Future<void> _requestPermissions() async {
    await Permission.camera.request();
  }

  // Function to capture screenshot
  Future<void> _captureScreenshot() async {
    try {
      // Capture the screenshot of the AR view
      RenderRepaintBoundary? boundary = _repaintKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;

      // Check if the boundary is null
      if (boundary == null) {
        print("RepaintBoundary not found");
        return;
      }

      ui.Image image = await boundary.toImage();  // Using ui.Image from dart:ui
      ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);

      // If byteData is null, return
      if (byteData == null) {
        print("Failed to convert image to bytes");
        return;
      }

      // Convert byteData to Uint8List
      Uint8List imageBytes = byteData.buffer.asUint8List();

      // Store captured screenshot in ViewSpaceScreen
      ViewSpaceScreen.addCapturedImage(imageBytes);

      // Navigate to ViewSpaceScreen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ViewSpaceScreen(),  // Navigate to the screen displaying the captured images
        ),
      );
    } catch (e) {
      print("Error capturing screenshot: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("AR Viewer - ${widget.model['name']}")),
      body: Stack(
        children: [
          // The AR view wrapped with RepaintBoundary to capture it
          RepaintBoundary(
            key: _repaintKey,
            child: ARView(
              onARViewCreated: onARViewCreated,
            ),
          ),
          // Screenshot button
          Positioned(
            bottom: 50,
            left: 20,
            child: FloatingActionButton(
              onPressed: _captureScreenshot,
              child: Icon(Icons.camera_alt),
              backgroundColor: Colors.blueAccent,
            ),
          ),
          // Close AR view and return to previous screen
          Positioned(
            top: 50,
            right: 20,
            child: FloatingActionButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Icon(Icons.close),
              backgroundColor: Colors.red,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: placeModelInFront,
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  void onARViewCreated(
      ARSessionManager sessionManager,
      ARObjectManager objectManager,
      ARAnchorManager anchorManager,
      ARLocationManager locationManager,
      ) {
    arSessionManager = sessionManager;
    arObjectManager = objectManager;

    arSessionManager.onInitialize(
      showFeaturePoints: true,
      showPlanes: true,
      showWorldOrigin: false,
    );

    arObjectManager.onInitialize();
  }

  Future<void> placeModelInFront() async {
    final model = widget.model;

    final newNode = ARNode(
      type: NodeType.webGLB,  // Using NodeType from the second code
      uri: model['url'],
      scale: vm.Vector3.all((model['scale'] as num).toDouble()),  // Using vm.Vector3
      position: vm.Vector3(0.0, 0.0, -1.0),  // Using vm.Vector3
      rotation: vm.Vector4(0.0, 1.0, 0.0, 0.0),
      // Using vm.Vector4
    );

    bool didAdd = await arObjectManager.addNode(newNode) ?? false;
    if (didAdd) node = newNode;
  }

  @override
  void dispose() {
    arSessionManager.dispose();
    super.dispose();
  }
}
