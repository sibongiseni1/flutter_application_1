import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/ticket.dart';

class AdminScreen extends StatefulWidget {
  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  List<Ticket> tickets = [];

  @override
  void initState() {
    super.initState();
    loadTickets();
  }

  Future<void> loadTickets() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('tickets');
    if (data != null) {
      setState(() {
        tickets = (jsonDecode(data) as List)
            .map((e) => Ticket.fromJson(e))
            .toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Admin Tickets')),
      body: ListView.builder(
        itemCount: tickets.length,
        itemBuilder: (_, i) {
          final t = tickets[i];
          return Card(
            child: ListTile(
              title: Text(t.description),
              subtitle: Text('${t.location} • ${t.status}'),
            ),
          );
        },
      ),
    );
  }
}