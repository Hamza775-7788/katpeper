class PostsModel {
  final int id;
  final String title;
  final String body;
  final String by;
  final String section;
  final String createdAt;
  final String image;

  PostsModel({
    required this.id,
    required this.image,
    required this.title,
    required this.body,
    required this.by,
    required this.section,
    required this.createdAt,
  });

  factory PostsModel.fromJson(json) {
    return PostsModel(
      id: json['id'],
      image: json['image'],
      title: json['title'],
      body: json['description'],
      by: json['author_id'].toString(),
      section: "",
      createdAt: json['created_at'],
    );
  }
}
