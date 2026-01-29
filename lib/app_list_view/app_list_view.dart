import 'package:figmaui/app_profile/rain_drop/rain_animation.dart';
import 'package:figmaui/dashboard/dashboard-view/dashboardView.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class applist_views extends StatefulWidget {
  const applist_views({super.key});

  @override
  State<applist_views> createState() => _applist_viewsState();
}

class _applist_viewsState extends State<applist_views> {
  int _selectedIndex = 0; // Track the active bottom icon

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green[800], // Darker green like your image
          centerTitle: true,
          elevation: 0,
          title: const Text(
            'My Account', // Updated title from your image
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
          ),
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
              size: 20,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),

        // --- 1. THE MAIN CONTENT ---
        body: TabBarView(
          children: [
            _buildMainProfileContent(), // Your existing machine UI
            const Center(child: Text("Orders Page")),
            const Center(child: Text("Settings Page")),
          ],
        ),

        // --- 2. THE BOTTOM NAVIGATION BAR (From your image) ---
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.green[700],
          unselectedItemColor: Colors.grey,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
            // You can also trigger specific functions here
            if (index == 1) {
              print("User tapped the Settings tab!");
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const dashboardView()),
              );
            }
            if (index == 3) {
              print("User tapped the Settings tab!");
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const rain_animation()),
              );
            }
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart_outlined),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.location_on_outlined),
              label: '',
            ),
          ],
        ),
      ),
    );
  }

  // Your existing machine detail UI (Keep your current Column/Stack here)
  Widget _buildMainProfileContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.grey, // Your border color
                width: 1.0, // Border thickness
              ),
            ),

            child: ListTile(
              leading: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(1),
                  border: Border.all(
                    color: Colors.grey, // Your border color
                    width: 1.0, // Border thickness
                  ),
                ),
                child: SizedBox(
                  width: 90,
                  height: 180,
                  child: Image.network(
                    'https://m.media-amazon.com/images/I/71n+oX8ELuL._SY879_.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              title: const Text(
                "Kumar Swamy",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text("KA 05 MB 8578"),
            ),
          ),

          // 3. Stats Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatCard("0", "In My Cart", Colors.deepPurpleAccent[100]!),
              _buildStatCard("8", "   Profile   ", Colors.greenAccent[400]!),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(height: 16.0),
              _buildListCard(
                'Notification',
                Icons.notifications,
                Colors.purple,
              ),
              SizedBox(height: 6.0),
              _buildListCard('Purchase History', Icons.history, Colors.green),
              SizedBox(height: 6.0),
              _buildListCard(
                'Seller Platform',
                Icons.two_mp,
                Colors.greenAccent,
              ),
            ],
          ),

          // ... (Insert your Stack, StatCards, and Contact Card here) ...
        ],
      ),
    );
  }

  // Assuming you have this defined somewhere for your stat cards
  Widget _buildStatCard(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontSize: 12)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // Assuming you have this defined somewhere for your stat cards
  Widget _buildListCard(String titleText, IconData iconData, Color color) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(2),
      ),
      child: ListTile(
        leading: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: Colors.white54, // Your border color
              width: 0.0, // Border thickness
            ),
          ),
          child: CircleAvatar(
            maxRadius: 20,
            child: Icon(iconData, color: color),
          ),
        ),
        title: Text(
          titleText,
          style: TextStyle(fontWeight: FontWeight.bold, height: 0),
        ),
      ),
    );
  }

  ////_buildStatCard(String s, String t, Color color) {}
}
