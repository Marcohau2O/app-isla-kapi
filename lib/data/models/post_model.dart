class Comment {
  final String author;
  final String content;
  final String? authorName;

  Comment({required this.author, required this.content, this.authorName,});

  factory Comment.fromJson(Map<String, dynamic> json) => Comment(
        author: json['author'],
        content: json['content'],
        authorName: json['author_name'],
      );
}

class Post {
  final int id;
  final String author;
  final String content;
  final String? imageUrl;
  final int likes;
  final DateTime createdAt;
  final List<Comment> comments;

  Post({
    required this.id,
    required this.author,
    required this.content,
    this.imageUrl,
    required this.likes,
    required this.createdAt,
    required this.comments,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      author: json['author'] ?? 'Anónimo',
      content: json['content'] ?? '',
      imageUrl: json['image_url'],
      likes: json['likes'] ?? 0,
      createdAt: DateTime.parse(json['created_at']),
      comments: (json['comments'] as List<dynamic>?)
                ?.map((c) => Comment.fromJson(c))
                .toList() ??
            [],
    );
  }
}
