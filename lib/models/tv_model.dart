class TVModel {
  final int id;
  final String name;
  final String image;

  TVModel({required this.id, required this.name, required this.image});

  factory TVModel.fromJson(Map json) {
    return TVModel(
      id: json['id'],
      name: json['name'],
      image: json['image']?['medium'] ?? "",
    );
  }
}
