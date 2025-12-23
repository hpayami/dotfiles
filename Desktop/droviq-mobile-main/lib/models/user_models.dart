class GetUserProfileResponseDTO {
  int? id;
  String? name;
  String? surname;
  String? salonName;
  String? adress;
  String? email;
  int? citizenNumber;
  String? phoneNumber;
  String? userDirectoryName;
  String? taxNumber;
  String? taxOffice;
  String? companyName;
  bool? isActive;
  int? countryId;
  int? stateId;
  int? townId;
  int? profileImageId;
  String? monday;
  String? tuesday;
  String? wednesday;
  String? thursday;
  String? friday;
  String? saturday;
  String? sunday;
  String? countryName;
  String? stateName;
  String? townName;
  String? profilePath;
  bool? permitEmail;
  bool? permitSms;
  String? wifiPass;

  GetUserProfileResponseDTO({
    this.id,
    this.name,
    this.surname,
    this.salonName,
    this.adress,
    this.email,
    this.citizenNumber,
    this.phoneNumber,
    this.userDirectoryName,
    this.taxNumber,
    this.taxOffice,
    this.companyName,
    this.isActive,
    this.countryId,
    this.stateId,
    this.townId,
    this.profileImageId,
    this.monday,
    this.tuesday,
    this.wednesday,
    this.thursday,
    this.friday,
    this.saturday,
    this.sunday,
    this.countryName,
    this.stateName,
    this.townName,
    this.profilePath,
    this.permitEmail,
    this.permitSms,
    this.wifiPass,
  });

  factory GetUserProfileResponseDTO.fromJson(Map<String, dynamic> json) {
    return GetUserProfileResponseDTO(
      id: json['id'],
      name: json['name'],
      surname: json['surname'],
      salonName: json['salonName'],
      adress: json['adress'],
      email: json['email'],
      citizenNumber: json['citizenNumber'],
      phoneNumber: json['phoneNumber'],
      userDirectoryName: json['userDirectoryName'],
      taxNumber: json['taxNumber'],
      taxOffice: json['taxOffice'],
      companyName: json['companyName'],
      isActive: json['isActive'],
      countryId: json['countryId'],
      stateId: json['stateId'],
      townId: json['townId'],
      profileImageId: json['profileImageId'],
      monday: json['monday'],
      tuesday: json['tuesday'],
      wednesday: json['wednesday'],
      thursday: json['thursday'],
      friday: json['friday'],
      saturday: json['saturday'],
      sunday: json['sunday'],
      countryName: json['countryName'],
      stateName: json['stateName'],
      townName: json['townName'],
      profilePath: json['profilePath'],
      permitEmail: json['permitEmail'],
      permitSms: json['permitSms'],
      wifiPass: json['wifiPass'],
    );
  }
}

class UploadFileResponseDto {
  int? id;
  int? creatorId;
  String? fileName;
  String? fileExtension;
  int? fileSize;
  String? filePath;
  bool? isPublic;
  bool? isActive;
  bool? isDeleted;
  String? createDate;
  String? modifiedDate;
  List<dynamic>? blogs;

  UploadFileResponseDto({
    this.id,
    this.creatorId,
    this.fileName,
    this.fileExtension,
    this.fileSize,
    this.filePath,
    this.isPublic,
    this.isActive,
    this.isDeleted,
    this.createDate,
    this.modifiedDate,
    this.blogs,
  });

  factory UploadFileResponseDto.fromJson(Map<String, dynamic> json) {
    return UploadFileResponseDto(
      id: json['id'],
      creatorId: json['creatorId'],
      fileName: json['fileName'],
      fileExtension: json['fileExtension'],
      fileSize: json['fileSize'],
      filePath: json['filePath'],
      isPublic: json['isPublic'],
      isActive: json['isActive'],
      isDeleted: json['isDeleted'],
      createDate: json['createDate'],
      modifiedDate: json['modifiedDate'],
      blogs: json['blogs'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'creatorId': creatorId,
      'fileName': fileName,
      'fileExtension': fileExtension,
      'fileSize': fileSize,
      'filePath': filePath,
      'isPublic': isPublic,
      'isActive': isActive,
      'isDeleted': isDeleted,
      'createDate': createDate,
      'modifiedDate': modifiedDate,
      'blogs': blogs,
    };
  }
}

class UpdateProfileRequestDto {
  String name;
  String surname;
  String phoneNumber;
  int? citizenNumber;
  String? salonName;
  String? address;
  String? monday;
  String? tuesday;
  String? wednesday;
  String? thursday;
  String? friday;
  String? saturday;
  String? sunday;
  int? profileId;
  int? countryId;
  int? stateId;
  int? townId;
  String? wifiPass;

  UpdateProfileRequestDto({
    required this.name,
    required this.surname,
    required this.phoneNumber,
    this.citizenNumber,
    this.salonName,
    this.address,
    this.monday,
    this.tuesday,
    this.wednesday,
    this.thursday,
    this.friday,
    this.saturday,
    this.sunday,
    this.profileId,
    this.countryId,
    this.stateId,
    this.townId,
    this.wifiPass,
  });

  factory UpdateProfileRequestDto.fromJson(Map<String, dynamic> json) {
    return UpdateProfileRequestDto(
      name: json['name'],
      surname: json['surname'],
      phoneNumber: json['phoneNumber'],
      citizenNumber: json['citizenNumber'],
      salonName: json['salonName'],
      address: json['address'],
      monday: json['monday'],
      tuesday: json['tuesday'],
      wednesday: json['wednesday'],
      thursday: json['thursday'],
      friday: json['friday'],
      saturday: json['saturday'],
      sunday: json['sunday'],
      profileId: json['profileId'],
      countryId: json['countryId'],
      stateId: json['stateId'],
      townId: json['townId'],
      wifiPass: json['wifiPass'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'surname': surname,
      'phoneNumber': phoneNumber,
      'citizenNumber': citizenNumber,
      'salonName': salonName,
      'address': address,
      'monday': monday,
      'tuesday': tuesday,
      'wednesday': wednesday,
      'thursday': thursday,
      'friday': friday,
      'saturday': saturday,
      'sunday': sunday,
      'profileId': profileId,
      'countryId': countryId,
      'stateId': stateId,
      'townId': townId,
      'wifiPass': wifiPass,
    };
  }
}

class StatisticsResponseDTO {
  final List<StatisticDTO> socialMediaStatistics;
  final List<StatisticDTO> generalStatistics;
  final List<UserFeedBackDTO> feedbacks;

  StatisticsResponseDTO({
    required this.socialMediaStatistics,
    required this.generalStatistics,
    required this.feedbacks,
  });

  factory StatisticsResponseDTO.fromJson(Map<String, dynamic> json) {
    return StatisticsResponseDTO(
      socialMediaStatistics: (json['socialMediaStatistics'] as List)
          .map((item) => StatisticDTO(title: item['payload'], count: item['count']))
          .toList(),
      generalStatistics: (json['generalStatistics'] as List)
          .map((item) => StatisticDTO.fromJson(item as Map<String, dynamic>))
          .toList(),
      feedbacks: (json['feedbacks'] as List)
          .map((item) => UserFeedBackDTO.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'socialMediaStatistics': socialMediaStatistics.map((e) => e.toJson()).toList(),
      'generalStatistics': generalStatistics.map((e) => e.toJson()).toList(),
      'feedbacks': feedbacks.map((e) => e.toJson()).toList(),
    };
  }
}
class StatisticDTO {
  int? count;
  String? title;

  StatisticDTO({this.count, this.title});

  factory StatisticDTO.fromJson(Map<String, dynamic> json) {
    return StatisticDTO(
      count: json['count'] as int?,
      title: _getEntityTitle(json['entity'] as int?),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'count': count,
      'title': title,
    };
  }


  static String? _getEntityTitle(dynamic entity) {
    if (entity == null) return null;

    switch (entity) {
      case 0:
        return 'ProfileView';
      case 1:
        return 'SocialMediaTitle';
      case 2:
        return 'SocialMediaLink';
      case 3:
        return 'GalleryTitle';
      case 4:
        return 'ServiceTitle';
      case 5:
        return 'GeneralInformationTitle';
      case 6:
        return 'ProductTitle';
      case 7:
        return 'RateUs';
      default:
        return 'Unknown';
    }
  }
}
class UserFeedBackDTO {
  final int? id;
  final int? personelId;
  final int? userProfileId;
  final int? rate;
  final String? userFeedback;
  final String? ipAddress;
  final String? createDate;

  UserFeedBackDTO({
    this.id,
    this.personelId,
    this.userProfileId,
    this.rate,
    this.userFeedback,
    this.ipAddress,
    this.createDate,
  });

  factory UserFeedBackDTO.fromJson(Map<String, dynamic> json) {
    return UserFeedBackDTO(
      id: json['id'] as int?,
      personelId: json['personelId'] as int?,
      userProfileId: json['userProfileId'] as int?,
      rate: json['rate'] as int?,
      userFeedback: json['userFeedback'] as String?,
      ipAddress: json['ipAddress'] as String?,
      createDate: json['createDate'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'personelId': personelId,
      'userProfileId': userProfileId,
      'rate': rate,
      'userFeedback': userFeedback,
      'ipAddress': ipAddress,
      'createDate': createDate,
    };
  }
}