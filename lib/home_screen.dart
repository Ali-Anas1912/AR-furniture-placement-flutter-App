import 'dart:ui';
import 'package:flutter/material.dart';
import 'furniture_categories_screen.dart';
import 'view_space_screen.dart';// Import the ViewSpaceScreen to navigate to it

class HomeScreen extends StatefulWidget {
  final String userName;

  HomeScreen({this.userName = "User"});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      _buildHomeContent(),
      // Other screens like CameraScreen(), ProfileScreen()
    ];

    return Scaffold(
      body: Stack(
        children: [
          Container(color: Color(0xFF2E3440)),
          screens[_selectedIndex],
        ],
      ),
      bottomNavigationBar: Container(
        margin: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 12)],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: BottomNavigationBar(
              backgroundColor: Colors.white.withOpacity(0.2),
              currentIndex: _selectedIndex,
              selectedItemColor: Colors.blueAccent,
              unselectedItemColor: Colors.white70,
              showSelectedLabels: false,
              showUnselectedLabels: false,
              onTap: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: "Camera"),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHomeContent() {
    final greeting = getGreeting();
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(
              padding: EdgeInsets.all(24),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.white.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hello, ${widget.userName}",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            greeting,
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                      CircleAvatar(
                        radius: 28,
                        backgroundImage: AssetImage("assets/user.jpg"),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  _buildSpaceCreationSection(),
                  SizedBox(height: 30),
                  _buildViewMySpaceSection(),  // Added View My Space button
                  SizedBox(height: 30),
                  Center(
                    child: Text(
                      "Welcome to the AR App!",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return "Good Morning";
    if (hour < 17) return "Good Afternoon";
    return "Good Evening";
  }

  Widget _buildSpaceCreationSection() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Create New Space",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Capture and design your roam with camera",
            style: TextStyle(fontSize: 14, color: Colors.white70),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/roam1.jpg"),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              SizedBox(width: 12),
              CircleAvatar(
                radius: 35,
                backgroundImage: AssetImage("assets/roam2.jpg"),
              ),
            ],
          ),
          SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              // Navigate to FurnitureCategoriesScreen
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FurnitureCategoriesScreen(),
                ),
              );
            },
            icon: Icon(Icons.add),
            label: Text("Create"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          )
        ],
      ),
    );
  }

  // View My Space Section (button to navigate to ViewSpaceScreen)
  Widget _buildViewMySpaceSection() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "View My Space",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "See saved designs and captured roam layouts",
            style: TextStyle(fontSize: 14, color: Colors.white70),
          ),
          SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              // Navigate to ViewSpaceScreen to view all captured images
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ViewSpaceScreen(),  // No need to pass capturedImages
                ),
              );
            },
            icon: Icon(Icons.folder_open),
            label: Text("View"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,  // Matching color with "Create"
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
