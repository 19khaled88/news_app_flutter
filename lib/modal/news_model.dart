class NewsModel {
  final String? id;
  final String title;
  final String category;
  final String image;
  final String details;
  final String date;
  final int? views;
  final String? videoLink;
  final int likesCount;

  NewsModel({
    this.id,
    required this.title,
    required this.category,
    required this.image,
    required this.details,
    required this.date,
    this.views,
    this.videoLink,
    required this.likesCount,
  });

  // Convert firestore -> Dart object
  factory NewsModel.fromFirestore(
    Map<String, dynamic> data,
    String documentId,
  ) {
    return NewsModel(
      id: documentId,
      title: data['title'] ?? '',
      category: data['category'] ?? '',
      image: data['image'] ?? '',
      details: data['details'] ?? '',
      date: data['date'] ?? '',
      views: data['views'] is int
          ? data['views']
          : int.tryParse(data['views'].toString()) ?? 0,
      videoLink: data['videoLink'],
      likesCount: data['likesCount'] is int
          ? data['likesCount']
          : int.tryParse(data['likesCount'].toString()) ?? 0,
    );
  }

  // convert dar object -> firestore
  Map<String, dynamic> otMap() {
    return {
      'title': title,
      'category': category,
      'image': image,
      'details': details,
      'date': date,
      'views': views,
      'videoLink': videoLink,
      'likesCount': likesCount,
    };
  }

  // NewsModel copyWith({
  //   String? id,
  //   String? title,
  //   String? category,
  //   String? image,
  //   String? details,
  //   String? date,
  //   int? likesCount,
  // }) {
  //   return NewsModel(
  //     id: id ?? this.id,
  //     title: title ?? this.title,
  //     category: category ?? this.category,
  //     image: image ?? this.image,
  //     details: details ?? this.details,
  //     date: date ?? this.date,
  //     likesCount: likesCount ?? this.likesCount,
  //   );
  // }
}
