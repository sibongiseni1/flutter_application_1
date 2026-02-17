import 'package:flutter/material.dart';
import 'panic_screen.dart';
import 'package:flutter_application_1/screens/maintenance.dart';
import 'package:flutter_application_1/screens/admin.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      appBar: AppBar(title: Text('Dashboard')),
      body: GridView.count(
        padding: EdgeInsets.all(20),
        crossAxisCount: isWide ? 3 : 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        children: [
          dashboardTile(
            context,
            Icons.warning,
            'Panic Button',
            Colors.red,
            PanicScreen(),
          ),
          dashboardTile(
            context,
            Icons.build,
            'Report Maintenance',
            Colors.orange,
            MaintenanceScreen(),
          ),
          dashboardTile(
            context,
            Icons.admin_panel_settings,
            'Admin Tickets',
            Colors.blue,
            AdminScreen(),
          ),
        ],
      ),
    );
  }

  Widget dashboardTile(
    BuildContext context,
    IconData icon,
    String title,
    Color color,
    Widget screen,
  ) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => screen),
      ),
      child: Card(
        elevation: 6,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: color),
            SizedBox(height: 10),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}