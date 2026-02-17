class Ticket{

  final String type;
  final String description;
  final String location;
  final String status;
  final String date;

  Ticket({
    required this.type,
    required this.description,
    required this.location,
    required this.status,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
    'tyoe' :type,
    'description':description,
    'location': location,
    'status':status,
    'date':date,
  };

  factory Ticket.fromJson(Map<String, dynamic >json)
  {
    return Ticket(type: json['type'], description: json['description'], location: json['location'], status: json['status'], date: json['date'],);
  }
}