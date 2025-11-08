class Comment {
  final int id;
  final String author;
  final String content;
  final DateTime createdAt;

  Comment({
    required this.id,
    required this.author,
    required this.content,
    required this.createdAt
    });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
        id: json['id'],
        author: json['author'],
        content: json['content'],
        createdAt: DateTime.parse(json['created_at']),
      );
  }
}

class Post {
  int id;
  String author;
  String content;
  int likes;
  bool liked;
  DateTime createdAt;
  List<Comment> comments;

  Post({
    required this.id,
    required this.author,
    required this.content,
    required this.likes,
    required this.liked,
    required this.createdAt,
    required this.comments,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      author: json['author'] ?? 'Anónimo',
      content: json['content'] ?? '',
      likes: json['likes'] ?? 0,
      liked: json['liked'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
      comments: (json['comments'] as List<dynamic>?)
                ?.map((c) => Comment.fromJson(c))
                .toList() ??
            [],
    );
  }
}
