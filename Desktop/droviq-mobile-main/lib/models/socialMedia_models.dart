class GetSocialMediasResponseDTO {
  int? id;
  int? userId;
  int? socialMediaPlatform;
  String? address;
  String? createDate;
  bool? isDeleted;

  GetSocialMediasResponseDTO({this.id, this.userId, this.socialMediaPlatform, this.address, this.createDate, this.isDeleted});

  factory GetSocialMediasResponseDTO.fromJson(Map<String, dynamic> json) {
    return GetSocialMediasResponseDTO(
      id: json['id'],
      userId: json['userId'],
      socialMediaPlatform: json['socialMediaPlatform'],
      address: json['address'],
      createDate: json['createDate'],
      isDeleted: json['isDeleted'],
    );
  }
}
class AddSocialMediaRequestDTO {
  int userId;
  String socialMediaPlatform;
  String address;

  AddSocialMediaRequestDTO({required this.userId, required this.socialMediaPlatform, required this.address});

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'socialMediaPlatform': socialMediaPlatform,
      'address': address,
    };
  }
}
class UpdateSocialMediaRequestDTO {
  int id;
  String socialMediaPlatform;
  String address;

  UpdateSocialMediaRequestDTO({required this.id, required this.socialMediaPlatform, required this.address});

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'socialMediaPlatform': socialMediaPlatform,
      'address': address,
    };
  }
}

enum SocialMediaType {
  Instagram,
  Facebook,
  Twitter,
  LinkedIn,
  TikTok,
  YouTube,
  Snapchat,
  Pinterest,
  Reddit,
  Tumblr,
  WhatsApp,
  Telegram,
  Discord,
  Other,
  GoogleRate;

  static SocialMediaType fromString(String value) {
    return SocialMediaType.values.firstWhere(
          (e) => e.toString().split('.').last == value,
      orElse: () => SocialMediaType.Other,
    );
  }

  static String fromIndex(int index) {
    if (index >= 0 && index < SocialMediaType.values.length) {
      return SocialMediaType.values[index].toJson();
    }
    throw ArgumentError('Index $index is out of range. Valid range is 0-${SocialMediaType.values.length - 1}');
  }

  String toJson() {
    return toString().split('.').last;
  }
}
