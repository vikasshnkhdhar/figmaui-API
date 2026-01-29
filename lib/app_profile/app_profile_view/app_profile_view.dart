import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class app_profile_view extends StatefulWidget {
  const app_profile_view({super.key});

  @override
  State<app_profile_view> createState() => _app_profile_viewState();
}
class _app_profile_viewState extends State<app_profile_view> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // Number of tabs
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          centerTitle: true,
          title: const Text(
            'Man Machines',
            style: TextStyle(color: Colors.white),
          ),
          leading: Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.reply, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
            const SizedBox(width: 8),
          ],
          // --- ADDED TABBAR HERE ---
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.info), text: "Details"),
              Tab(icon: Icon(Icons.history), text: "History"),
              Tab(icon: Icon(Icons.settings), text: "Specs"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // TAB 1: Your existing scrollable content
            _buildMainProfileContent(),

            // TAB 2: Placeholder content
            const Center(child: Text("History Content Here")),

            // TAB 3: Placeholder content
            const Center(child: Text("Specifications Content Here")),
          ],
        ),
      ),
    );
  }

  // Extracted your original UI into a helper method for clarity
  Widget _buildMainProfileContent() {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Image Stack
            Stack(
              alignment: Alignment.center,
              children: [
                Image.network(
                  'https://m.media-amazon.com/images/I/71n+oX8ELuL._SY879_.jpg',
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 15,
                  right: 15,
                  child: _iconContainer(Icons.chat_bubble_outline),
                ),
                Positioned(
                  bottom: 15,
                  right: 15,
                  child: _iconContainer(Icons.thumb_up_outlined),
                ),
                Positioned(
                  bottom: 15,
                  child: Row(
                    children: List.generate(4, (index) =>
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: index == 0 ? Colors.white : Colors.white54,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ),
                  ),
                ),
              ],
            ),

            // 2. Title Section
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "JCB 3DX 2018 Model – 36.6 Lac",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            // 3. Stats Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatCard("Running Hrs", "250 Hrs", Colors.red[100]!),
                _buildStatCard("Rating", "4.5 Stars", Colors.yellow[200]!),
                _buildStatCard("Kms", "40000 Kms", Colors.purple[100]!),
              ],
            ),

            // 4. Contact Card
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const ListTile(
                leading: CircleAvatar(backgroundImage: NetworkImage('https://placehold.co/100')),
                title: Text("Kumar Swamy", style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text("KA 05 MB 8578"),
                trailing: Icon(Icons.eighteen_mp, color: Colors.green, size: 40),
              ),
            ),

            // 5. Price Info
            Container(
              margin: const EdgeInsets.all(6),
              padding: const EdgeInsets.all(30), // Reduced padding to fit better
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                children: [
                  Text("1. Price - 35.5 Lakhs"),
                  Text("2. Mileage Good: 15km/Ltr"),
                  Text("3. Diesel: Of 3ltr/Hr."),
                ],
              ),
            ),

            // 6. Book Button
            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () => print("Button Pressed!"),
                child: const Text('Book', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper for the icon buttons on the image
  Widget _iconContainer(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 28),
    );
  }

  // Assuming you have this defined somewhere for your stat cards
  Widget _buildStatCard(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontSize: 12)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}