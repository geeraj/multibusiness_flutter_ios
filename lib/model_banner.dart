class BannerModel {
  final String image;
  final String url;

  BannerModel({required this.image, required this.url});

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      image: json['image'] ?? '',
      url: json['url'] ?? '',
    );
  }
}
