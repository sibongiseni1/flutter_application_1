class Ticket {
  final String id;
  final String type;
  final String description;
  final String location;
  final String status;
  final String date;
  final double latitude;
  final double longitude;

  Ticket({
    required this.id,
    required this.type,
    required this.description,
    required this.location,
    required this.status,
    required this.date,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'description': description,
        'location': location,
        'status': status,
        'date': date,
        'latitude': latitude,
        'longitude': longitude,
      };

  factory Ticket.fromJson(Map<String, dynamic> json) => Ticket(
        id: json['id'],
        type: json['type'],
        description: json['description'],
        location: json['location'],
        status: json['status'],
        date: json['date'],
        latitude: json['latitude'],
        longitude: json['longitude'],
      );
}