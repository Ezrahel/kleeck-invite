class Event {
  final String id;
  final String title;
  final String description;
  final DateTime dateTime;
  final String location;
  final String imageUrl;
  final double price;
  final String category;
  final String organizer;
  final int attendees;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.location,
    required this.imageUrl,
    required this.price,
    required this.category,
    required this.organizer,
    required this.attendees,
  });
}
