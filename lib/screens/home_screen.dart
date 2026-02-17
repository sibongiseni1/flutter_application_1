import 'package:flutter/material.dart';
import '../models/user_role.dart';
import 'panic_screen.dart';
import 'maintenance.dart';
import 'admin.dart';

class HomeScreen extends StatelessWidget {
  final UserRole role;
  HomeScreen({required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dashboard')),
      body: GridView.count(
        crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
        padding: EdgeInsets.all(20),
        children: [
          dashboard(context, 'PANIC', Icons.warning, PanicScreen()),
          dashboard(context, 'MAINTENANCE', Icons.build, MaintenanceScreen()),
          if (role == UserRole.admin)
            dashboard(context, 'ADMIN', Icons.admin_panel_settings,
                AdminDashboard()),
        ],
      ),
    );
  }

  Widget dashboard(
      BuildContext c, String t, IconData i, Widget s) {
    return InkWell(
      onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => s)),
      child: Card(
        elevation: 6,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [Icon(i, size: 40), Text(t)],
          ),
        ),
      ),
    );
  }
}