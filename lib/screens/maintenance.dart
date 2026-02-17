import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../models/ticket.dart';
import '../services/storage_service.dart';

class MaintenanceScreen extends StatefulWidget {
  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  final desc = TextEditingController();
  final loc = TextEditingController();
  final storage = StorageService();

  Future<void> submit() async {
    final p = await Geolocator.getCurrentPosition();
    await storage.saveTicket(
      Ticket(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        type: 'Maintenance',
        description: desc.text,
        location: loc.text,
        status: 'Open',
        date: DateTime.now().toString(),
        latitude: p.latitude,
        longitude: p.longitude,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext c) {
    return Scaffold(
      appBar: AppBar(title: Text('Maintenance')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: desc, decoration: InputDecoration(labelText: 'Issue')),
            TextField(controller: loc, decoration: InputDecoration(labelText: 'Location')),
            SizedBox(height: 20),
            ElevatedButton(onPressed: submit, child: Text('Submit Ticket')),
          ],
        ),
      ),
    );
  }
}