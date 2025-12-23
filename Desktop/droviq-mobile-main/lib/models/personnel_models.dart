class PersonnelDto {
  int? id;
  int? parentUserId;
  int? profileImageId;
  double? rate;
  String? fullName;
  String? description;
  String? profilePath;


  PersonnelDto({
    this.id,
    this.parentUserId,
    this.profileImageId,
    this.rate,
    this.fullName,
    this.description,
    this.profilePath,
  });

  factory PersonnelDto.fromJson(Map<String, dynamic> json) {
    return PersonnelDto(
      id: json['id'],
      parentUserId: json['parentUserId'],
      profileImageId: json['profileImageId'],
      rate: json['rate'],
      fullName: json['fullName'],
      description: json['description'],
      profilePath: json['profilePath'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parentUserId': parentUserId,
      'profileImageId': profileImageId,
      'rate': rate,
      'fullName': fullName,
      'description': description,
      'profilePath': profilePath,
    };
  }
}
class AddPersonnelDto {
  int? profileImageId;
  String? fullName;
  String? description;

  AddPersonnelDto({
    this.profileImageId,
    this.fullName,
    this.description,
  });

  factory AddPersonnelDto.fromJson(Map<String, dynamic> json) {
    return AddPersonnelDto(
      profileImageId: json['profileImageId'],
      fullName: json['fullName'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'profileImageId': profileImageId,
      'fullName': fullName,
      'description': description,
    };
  }
}
class EditPersonnelDto {
  int? id;
  int? profileImageId;
  int? parentUserId;
  String? fullName;
  String? description;

  EditPersonnelDto({
    this.id,
    this.profileImageId,
    this.parentUserId,
    this.fullName,
    this.description,
  });

  factory EditPersonnelDto.fromJson(Map<String, dynamic> json) {
    return EditPersonnelDto(
      id: json['id'],
      profileImageId: json['profileImageId'],
      parentUserId: json['parentUserId'],
      fullName: json['fullName'],
      description: json['description']
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'profileImageId': profileImageId,
      'parentUserId': parentUserId,
      'fullName': fullName,
      'description': description,
    };
  }
}