abstract class BaseDTO {
  int? id;
  String? name;
  int? priority;
  bool? isActive;
  bool? isDeleted;

  BaseDTO({
    this.id,
    this.name,
    this.priority,
    this.isActive,
    this.isDeleted,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BaseDTO &&
        other.id == id &&
        other.name == name &&
        other.priority == priority &&
        other.isActive == isActive &&
        other.isDeleted == isDeleted;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    name.hashCode ^
    priority.hashCode ^
    isActive.hashCode ^
    isDeleted.hashCode;
  }
}
class CountryDto extends BaseDTO {
  String? isoCode;
  List<dynamic>? states;

  CountryDto({
    super.id,
    super.name,
    super.priority,
    super.isActive,
    super.isDeleted,
    this.isoCode,
    this.states,
  });

  factory CountryDto.fromJson(Map<String, dynamic> json) {
    return CountryDto(
      id: json['id'],
      name: json['name'],
      priority: json['priority'],
      isActive: json['isActive'],
      isDeleted: json['isDeleted'],
      isoCode: json['isoCode'],
      states: json['states'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'priority': priority,
      'isActive': isActive,
      'isDeleted': isDeleted,
      'isoCode': isoCode,
      'states': states,
    };
  }

  CountryDto copyWith({
    int? id,
    String? name,
    int? priority,
    bool? isActive,
    bool? isDeleted,
    String? isoCode,
    List<dynamic>? states,
  }) {
    return CountryDto(
      id: id ?? this.id,
      name: name ?? this.name,
      priority: priority ?? this.priority,
      isActive: isActive ?? this.isActive,
      isDeleted: isDeleted ?? this.isDeleted,
      isoCode: isoCode ?? this.isoCode,
      states: states ?? this.states,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CountryDto &&
        super == other &&
        other.isoCode == isoCode &&
        other.states == states;
  }

  @override
  int get hashCode {
    return super.hashCode ^
    isoCode.hashCode ^
    states.hashCode;
  }
}
class StateDto extends BaseDTO {
  int? countryId;
  dynamic country;
  List<dynamic>? towns;

  StateDto({
    super.id,
    super.name,
    super.priority,
    super.isActive,
    super.isDeleted,
    this.countryId,
    this.country,
    this.towns,
  });

  factory StateDto.fromJson(Map<String, dynamic> json) {
    return StateDto(
      id: json['id'],
      name: json['name'],
      priority: json['priority'],
      isActive: json['isActive'],
      isDeleted: json['isDeleted'],
      countryId: json['countryId'],
      country: json['country'],
      towns: json['towns'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'priority': priority,
      'isActive': isActive,
      'isDeleted': isDeleted,
      'countryId': countryId,
      'country': country,
      'towns': towns,
    };
  }

  StateDto copyWith({
    int? id,
    String? name,
    int? priority,
    bool? isActive,
    bool? isDeleted,
    int? countryId,
    dynamic country,
    List<dynamic>? towns,
  }) {
    return StateDto(
      id: id ?? this.id,
      name: name ?? this.name,
      priority: priority ?? this.priority,
      isActive: isActive ?? this.isActive,
      isDeleted: isDeleted ?? this.isDeleted,
      countryId: countryId ?? this.countryId,
      country: country ?? this.country,
      towns: towns ?? this.towns,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StateDto &&
        super == other &&
        other.countryId == countryId &&
        other.country == country &&
        other.towns == towns;
  }

  @override
  int get hashCode {
    return super.hashCode ^
    countryId.hashCode ^
    country.hashCode ^
    towns.hashCode;
  }
}
class TownDto extends BaseDTO {
  int? stateId;
  dynamic state;

  TownDto({
    super.id,
    super.name,
    super.priority,
    super.isActive,
    super.isDeleted,
    this.stateId,
    this.state,
  });

  factory TownDto.fromJson(Map<String, dynamic> json) {
    return TownDto(
      id: json['id'],
      name: json['name'],
      priority: json['priority'],
      isActive: json['isActive'],
      isDeleted: json['isDeleted'],
      stateId: json['stateId'],
      state: json['state'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'priority': priority,
      'isActive': isActive,
      'isDeleted': isDeleted,
      'stateId': stateId,
      'state': state,
    };
  }

  TownDto copyWith({
    int? id,
    String? name,
    int? priority,
    bool? isActive,
    bool? isDeleted,
    int? stateId,
    dynamic state,
  }) {
    return TownDto(
      id: id ?? this.id,
      name: name ?? this.name,
      priority: priority ?? this.priority,
      isActive: isActive ?? this.isActive,
      isDeleted: isDeleted ?? this.isDeleted,
      stateId: stateId ?? this.stateId,
      state: state ?? this.state,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TownDto &&
        super == other &&
        other.stateId == stateId &&
        other.state == state;
  }

  @override
  int get hashCode {
    return super.hashCode ^
    stateId.hashCode ^
    state.hashCode;
  }
}

class AddressDto {
  int? id;
  int? userId;
  int? countryId;
  int? stateId;
  int? townId;
  String? addressLine;
  String? phoneNumber;
  double? latitude;
  double? longitude;
  String? createDate;
  bool? isDeleted;
  CountryDto? country;
  StateDto? state;
  TownDto? town;

  AddressDto({
    this.id,
    this.userId,
    this.countryId,
    this.stateId,
    this.townId,
    this.addressLine,
    this.phoneNumber,
    this.latitude,
    this.longitude,
    this.createDate,
    this.isDeleted,
    this.country,
    this.state,
    this.town,
  });

  factory AddressDto.fromJson(Map<String, dynamic> json) {
    return AddressDto(
      id: json['id'],
      userId: json['userId'],
      countryId: json['countryId'],
      stateId: json['stateId'],
      townId: json['townId'],
      addressLine: json['addressLine'],
      phoneNumber: json['phoneNumber'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      createDate: json['createDate'],
      isDeleted: json['isDeleted'],
      country: json['country'] != null
          ? CountryDto.fromJson(json['country'])
          : null,
      state: json['state'] != null
          ? StateDto.fromJson(json['state'])
          : null,
      town: json['town'] != null
          ? TownDto.fromJson(json['town'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'countryId': countryId,
      'stateId': stateId,
      'townId': townId,
      'addressLine': addressLine,
      'phoneNumber': phoneNumber,
      'latitude': latitude,
      'longitude': longitude,
      'createDate': createDate,
      'isDeleted': isDeleted,
      'country': country?.toJson(),
      'state': state?.toJson(),
      'town': town?.toJson(),
    };
  }

  AddressDto copyWith({
    int? id,
    int? userId,
    int? countryId,
    int? stateId,
    int? townId,
    String? addressLine,
    String? phoneNumber,
    double? latitude,
    double? longitude,
    String? createDate,
    bool? isDeleted,
    CountryDto? country,
    StateDto? state,
    TownDto? town,
  }) {
    return AddressDto(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      countryId: countryId ?? this.countryId,
      stateId: stateId ?? this.stateId,
      townId: townId ?? this.townId,
      addressLine: addressLine ?? this.addressLine,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      createDate: createDate ?? this.createDate,
      isDeleted: isDeleted ?? this.isDeleted,
      country: country ?? this.country,
      state: state ?? this.state,
      town: town ?? this.town,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AddressDto &&
        other.id == id &&
        other.userId == userId &&
        other.countryId == countryId &&
        other.stateId == stateId &&
        other.townId == townId &&
        other.addressLine == addressLine &&
        other.phoneNumber == phoneNumber &&
        other.latitude == latitude &&
        other.longitude == longitude &&
        other.createDate == createDate &&
        other.isDeleted == isDeleted &&
        other.country == country &&
        other.state == state &&
        other.town == town;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    userId.hashCode ^
    countryId.hashCode ^
    stateId.hashCode ^
    townId.hashCode ^
    addressLine.hashCode ^
    phoneNumber.hashCode ^
    latitude.hashCode ^
    longitude.hashCode ^
    createDate.hashCode ^
    isDeleted.hashCode ^
    country.hashCode ^
    state.hashCode ^
    town.hashCode;
  }
}
class AddAddressDto {
  int? userId;
  int? countryId;
  int? stateId;
  int? townId;
  String? addressLine;
  String? phoneNumber;
  double? latitude;
  double? longitude;

  AddAddressDto({
    this.userId,
    this.countryId,
    this.stateId,
    this.townId,
    this.addressLine,
    this.phoneNumber,
    this.latitude,
    this.longitude,
  });

  factory AddAddressDto.fromJson(Map<String, dynamic> json) {
    return AddAddressDto(
      userId: json['userId'],
      countryId: json['countryId'],
      stateId: json['stateId'],
      townId: json['townId'],
      addressLine: json['addressLine'],
      phoneNumber: json['phoneNumber'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'countryId': countryId,
      'stateId': stateId,
      'townId': townId,
      'addressLine': addressLine,
      'phoneNumber': phoneNumber,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  AddAddressDto copyWith({
    int? userId,
    int? countryId,
    int? stateId,
    int? townId,
    String? addressLine,
    String? phoneNumber,
    double? latitude,
    double? longitude,
  }) {
    return AddAddressDto(
      userId: userId ?? this.userId,
      countryId: countryId ?? this.countryId,
      stateId: stateId ?? this.stateId,
      townId: townId ?? this.townId,
      addressLine: addressLine ?? this.addressLine,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AddAddressDto &&
        other.userId == userId &&
        other.countryId == countryId &&
        other.stateId == stateId &&
        other.townId == townId &&
        other.addressLine == addressLine &&
        other.phoneNumber == phoneNumber &&
        other.latitude == latitude &&
        other.longitude == longitude;
  }

  @override
  int get hashCode {
    return userId.hashCode ^
    countryId.hashCode ^
    stateId.hashCode ^
    townId.hashCode ^
    addressLine.hashCode ^
    phoneNumber.hashCode ^
    latitude.hashCode ^
    longitude.hashCode;
  }
}
class EditAddressDto {
  int? id;
  int? userId;
  int? countryId;
  int? stateId;
  int? townId;
  String? addressLine;
  String? phoneNumber;
  double? latitude;
  double? longitude;

  EditAddressDto({
    this.id,
    this.userId,
    this.countryId,
    this.stateId,
    this.townId,
    this.addressLine,
    this.phoneNumber,
    this.latitude,
    this.longitude,
  });

  factory EditAddressDto.fromJson(Map<String, dynamic> json) {
    return EditAddressDto(
      id: json['id'],
      userId: json['userId'],
      countryId: json['countryId'],
      stateId: json['stateId'],
      townId: json['townId'],
      addressLine: json['addressLine'],
      phoneNumber: json['phoneNumber'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'countryId': countryId,
      'stateId': stateId,
      'townId': townId,
      'addressLine': addressLine,
      'phoneNumber': phoneNumber,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  EditAddressDto copyWith({
    int? id,
    int? userId,
    int? countryId,
    int? stateId,
    int? townId,
    String? addressLine,
    String? phoneNumber,
    double? latitude,
    double? longitude,
  }) {
    return EditAddressDto(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      countryId: countryId ?? this.countryId,
      stateId: stateId ?? this.stateId,
      townId: townId ?? this.townId,
      addressLine: addressLine ?? this.addressLine,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is EditAddressDto &&
        other.id == id &&
        other.userId == userId &&
        other.countryId == countryId &&
        other.stateId == stateId &&
        other.townId == townId &&
        other.addressLine == addressLine &&
        other.phoneNumber == phoneNumber &&
        other.latitude == latitude &&
        other.longitude == longitude;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    userId.hashCode ^
    countryId.hashCode ^
    stateId.hashCode ^
    townId.hashCode ^
    addressLine.hashCode ^
    phoneNumber.hashCode ^
    latitude.hashCode ^
    longitude.hashCode;
  }
}

