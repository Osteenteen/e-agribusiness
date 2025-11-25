import 'market_dashboard.dart';
import 'weather_dashboard.dart';
import 'profile_page.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(
        title: const Text("E-Agribusiness Dashboard"),
        backgroundColor: Colors.green,
        elevation: 0,
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.green,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Icon(Icons.agriculture, size: 60, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    "E-Agribusiness",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.dashboard),
              title: const Text("Dashboard"),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.eco),
              title: const Text("Crops"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/crops');
              },
            ),

            ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: const Text("Market"),
              onTap: () {
            Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MarketDashboard()),
              );
            },
            ),

            ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Weather"),
            onTap: () {
            Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const WeatherDashboard()),
            );
            },
            ),

            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: (){
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const ProfilePage(
          userName: "John Doe", // Replace with real data from Firebase if needed
          email: "john.doe@example.com",
          photoUrl: null, // Add URL if you have user profile image
        ),
      ),
    );
  },
            ),

            const Divider(),

            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: () {
                Navigator.pushReplacementNamed(context, '/login');
              },
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome to E-Agribusiness",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _dashboardCard(
                    title: "Crops",
                    icon: Icons.eco,
                    color: Colors.green.shade600,
                    onTap: () => Navigator.pushNamed(context, '/crops'),
                  ),
                  _dashboardCard(
                    title: "Market",
                    icon: Icons.shopping_basket,
                    color: Colors.orange.shade600,
                    onTap: () {
            Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MarketDashboard()),
              );
            },
                  ),
                  _dashboardCard(
                    title: "Weather",
                    icon: Icons.cloud,
                    color: Colors.blue.shade600,
                    onTap: () {
                    Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const WeatherDashboard()),
                    );
                    },
                  ),
                  _dashboardCard(
                    title: "Profile",
                    icon: Icons.person,
                    color: Colors.purple.shade600,
                    onTap: () {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const ProfilePage(
          userName: "John Doe",
          email: "john.doe@example.com",
        ),
      ),
    );
  },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dashboardCard({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 50),
            const SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            )
          ],
        ),
      ),
    );
  }
}
