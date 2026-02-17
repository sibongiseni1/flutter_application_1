import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../models/ticket.dart';

class AdminDashboard extends StatefulWidget {
  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final storage = StorageService();
  List<Ticket> tickets = [];

  @override
  void initState() {
    load();
    super.initState();
  }

  Future<void> load() async {
    tickets = await storage.getTickets();
    setState(() {});
  }

  @override
  Widget build(BuildContext c) {
    final open = tickets.where((t) => t.status == 'Open').length;

    return Scaffold(
      appBar: AppBar(title: Text('Admin Dashboard')),
      body: Column(
        children: [
          ListTile(title: Text('Total Tickets'), trailing: Text('${tickets.length}')),
          ListTile(title: Text('Open Tickets'), trailing: Text('$open')),
          Expanded(
            child: ListView.builder(
              itemCount: tickets.length,
              itemBuilder: (_, i) {
                final t = tickets[i];
                return Card(
                  child: ListTile(
                    title: Text(t.description),
                    subtitle: Text('${t.location} • ${t.status}'),
                    trailing: IconButton(
                      icon: Icon(Icons.check),
                      onPressed: () async {
                        await storage.updateTicketStatus(t.id, 'Closed');
                        load();
                      },
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}