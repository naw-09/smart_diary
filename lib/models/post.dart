class Post {
  int? id;
  String content;
  String? imagePath;
  String createdAt;

  Post({this.id, required this.content, this.imagePath, required this.createdAt});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'content': content,
      'image_path': imagePath,
      'created_at': createdAt,
    };
  }

  factory Post.fromMap(Map<String, dynamic> map) {
    return Post(
      id: map['id'],
      content: map['content'],
      imagePath: map['image_path'],
      createdAt: map['created_at'],
    );
  }
}
