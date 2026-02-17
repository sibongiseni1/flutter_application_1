import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/ticket.dart';

class StorageService {
  static const _ticketKey = 'tickets';

  Future<List<Ticket>> getTickets() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_ticketKey);
    if (raw == null) return [];
    return (jsonDecode(raw) as List)
        .map((e) => Ticket.fromJson(e))
        .toList();
  }

  Future<void> saveTicket(Ticket ticket) async {
    final prefs = await SharedPreferences.getInstance();
    final tickets = await getTickets();
    tickets.add(ticket);
    prefs.setString(
        _ticketKey, jsonEncode(tickets.map((e) => e.toJson()).toList()));
  }

  Future<void> updateTicketStatus(String id, String status) async {
    final prefs = await SharedPreferences.getInstance();
    final tickets = await getTickets();
    final updated = tickets.map((t) {
      if (t.id == id) {
        return Ticket(
          id: t.id,
          type: t.type,
          description: t.description,
          location: t.location,
          status: status,
          date: t.date,
          latitude: t.latitude,
          longitude: t.longitude,
        );
      }
      return t;
    }).toList();

    prefs.setString(
        _ticketKey, jsonEncode(updated.map((e) => e.toJson()).toList()));
  }
}