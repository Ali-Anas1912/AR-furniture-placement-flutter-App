import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'ar_view_screen.dart';

class FurnitureCategoriesScreen extends StatelessWidget {
  final List<Map<String, String>> categories = [
    {"name": "Chair", "image": "assets/chair.jpg"},
    {"name": "Sofa", "image": "assets/sofa.jpg"},
    {"name": "Bed", "image": "assets/bed.jpg"},
    {"name": "Table", "image": "assets/table.jpg"},
    {"name": "Dining Table", "image": "assets/dining.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Choose Furniture"),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF2E3440), Color(0xFF3B4252)],
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: categories.length,
          itemBuilder: (context, index) {            final item = categories[index];
            return GestureDetector(
              onTap: () async {
                final categoryName = item['name'];
                print("🔍 Tapped on: $categoryName");

                try {
                  final snapshot = await FirebaseFirestore.instance
                      .collection('models')
                      .where('category', isEqualTo: categoryName)
                      .limit(1)
                      .get();

                  print("📦 Documents found: ${snapshot.docs.length}");

                  if (snapshot.docs.isNotEmpty) {
                    final model = snapshot.docs.first.data();
                    print("✅ Model loaded: ${model['name']}");

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ARViewScreen(model: model),
                      ),
                    );
                  } else {
                    print("❌ No model found for category: $categoryName");
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("No model found for $categoryName")),
                    );
                  }
                } catch (e) {
                  print("🔥 Error fetching model: $e");
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Error loading model for $categoryName")),
                  );
                }
              },
              child: Container(
                height: 180,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: AssetImage(item['image']!),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.black.withOpacity(0.4),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    item['name']!,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
