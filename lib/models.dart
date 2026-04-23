class Video {
  final String file , title , description, upload_at;
  final String thumbnail;
  final int id , user , views , likes;
  final double duration;
  Video({
    required this.file,
    required this.title,
    required this.description,
    required this.thumbnail,
    required this.upload_at,
    required this.id,
    required this.user,
    required this.likes,
    required this.views,
    required this.duration,
  });
  factory Video.fromJson(Map<String,dynamic> json){
    return Video(
      id : json['id'],
      file : json['file'],
      title : json['title'],
      description : json['description'],
      thumbnail : json['thumbnail'],
      upload_at : json['upload_at'],
      views : json['views'],
      likes : json['likes'],
      duration : json['duration'],
      user: json['user'],
    );
  }
}