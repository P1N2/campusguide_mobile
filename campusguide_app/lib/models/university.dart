class University {
  final int id;
  final String name;
  final String slogan;
  final String description;
  final String location;
  final String mediaUrl;

  University({
    required this.id,
    required this.name,
    required this.slogan,
    required this.description,
    required this.location,
    required this.mediaUrl,
  });

  factory University.fromJson(Map<String, dynamic> json) {
    return University(
      id: json['id'],
      name: json['name'] ?? '',
      slogan: json['slogan'] ?? '',
      description: json['description'] ?? '',
      location: json['location'] ?? '',
      mediaUrl: json['media_url'] ?? '',
    );
  }
}
