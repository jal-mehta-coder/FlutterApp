class Event {
  final int id;
  final String name;
  final String category;
  final String city;
  final int price;
  final String imageUrl;
  final String shortDescription;
  final String description;
  final String date;
  final String time;
  final String venue;

  const Event({
    required this.id,
    required this.name,
    required this.category,
    required this.city,
    required this.price,
    required this.imageUrl,
    required this.shortDescription,
    required this.description,
    required this.date,
    required this.time,
    required this.venue,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: (json['id'] as num).toInt(),
      name: (json['name'] ?? '').toString(),
      category: (json['category'] ?? '').toString(),
      city: (json['city'] ?? '').toString(),
      price: (json['price'] as num?)?.toInt() ?? 0,
      imageUrl: (json['image_url'] ?? '').toString(),
      shortDescription: (json['short_description'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      date: (json['date'] ?? '').toString(),
      time: (json['time'] ?? '').toString(),
      venue: (json['venue'] ?? '').toString(),
    );
  }
}
