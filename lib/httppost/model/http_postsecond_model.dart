// TODO Implement this library.


class Rooted {
  int? userId;
  int? id;
  String? title;
  String? body;

  Rooted({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,

  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['userId'] = userId;
    data['id'] = id;
    data['title'] = title;
    data['body'] = body;
    return data;
  }

  factory Rooted.fromJson(Map<String, dynamic> json) {
    return Rooted(
      userId: json['userId'],
      id: json['id'],
      title: json['title'],
      body: json['body'],

    );
  }
}

