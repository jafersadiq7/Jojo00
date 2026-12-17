class MediaItem {
  final String id;
  final String title;
  final String imageUrl;
  final String description;
  final String videoUrl;
  final String year;
  final String rating;

  MediaItem({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.description,
    required this.videoUrl,
    this.year = '',
    this.rating = '',
  });

  factory MediaItem.fromJson(Map<String, dynamic> json) {
    final rawImg = (json['img'] ??
            json['image'] ??
            json['poster'] ??
            json['imgObjUrl'] ??
            '')
        .toString();

    final rawVideo = (json['video'] ??
            json['videoUrl'] ??
            json['url'] ??
            json['stream_url'] ??
            '')
        .toString();

    return MediaItem(
      id: (json['id'] ?? json['nb'] ?? '').toString(),
      title: (json['title'] ?? json['en_title'] ?? json['ar_title'] ?? 'بدون عنوان')
          .toString(),
      imageUrl: rawImg.startsWith('http')
          ? rawImg
          : (rawImg.isNotEmpty ? 'https://cnth2.shabakaty.com/$rawImg' : ''),
      description: (json['description'] ??
              json['en_content'] ??
              json['ar_content'] ??
              'لا يوجد وصف متاح.')
          .toString(),
      videoUrl: rawVideo.startsWith('http')
          ? rawVideo
          : (rawVideo.isNotEmpty ? 'https://cnth2.shabakaty.com/$rawVideo' : ''),
      year: (json['year'] ?? '').toString(),
      rating: (json['stars'] ?? json['rating'] ?? '').toString(),
    );
  }
}
