class LoginResponseDTO{
  List<String>? claims;
  String? token;
  String? expiration;
  String? refreshToken;
  String? profilePath;
  String? groupRole;
  String? name;
  String? surname;
  int? id;

  LoginResponseDTO({
    this.token,
    this.claims,
    this.refreshToken,
    this.expiration,
    this.profilePath,
    this.groupRole,
    this.name,
    this.surname,
    this.id,
  });

  factory LoginResponseDTO.fromJson(Map<String, dynamic> json) {
    return LoginResponseDTO(
      token: json['token'],
      claims: json['claims'],
      refreshToken: json['refreshToken'],
      expiration: json['expiration'],
      profilePath: json['profilePath'],
      groupRole: json['groupRole'],
      name: json['name'],
      surname: json['surname'],
      id: json['id'],
    );
  }
}