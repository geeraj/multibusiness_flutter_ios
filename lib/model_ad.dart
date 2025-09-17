class AdModel {
  final String image;
  final String url;

  AdModel({required this.image, required this.url});

  factory AdModel.fromJson(Map<String, dynamic> json) {
    return AdModel(
      image: json['image'] ?? '',
      url: json['url'] ?? '',
    );
  }
}
