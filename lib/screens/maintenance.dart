import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/ticket.dart';

class MaintenanceScreen extends StatefulWidget {
  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  final descCtrl = TextEditingController();
  final locCtrl = TextEditingController();

  Future<void> submitTicket() async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getString('tickets');
    List tickets = existing == null ? [] : jsonDecode(existing);

    tickets.add(Ticket(
      type: 'Maintenance',
      description: descCtrl.text,
      location: locCtrl.text,
      status: 'Open',
      date: DateTime.now().toString(),
    ).toJson());

    prefs.setString('tickets', jsonEncode(tickets));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Report Maintenance')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: descCtrl, decoration: InputDecoration(labelText: 'Issue')),
            TextField(controller: locCtrl, decoration: InputDecoration(labelText: 'Location')),
            SizedBox(height: 20),
            ElevatedButton(onPressed: submitTicket, child: Text('Submit')),
          ],
        ),
      ),
    );
  }
}