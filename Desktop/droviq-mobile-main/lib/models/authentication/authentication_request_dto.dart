import 'package:drov/utils/firebase/notification/notification_module.dart';

class LoginRequestDTO {
  final String email;
  final String password;

  const LoginRequestDTO({required this.email,required this.password});

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'firebaseToken': NotificationModule().fcmToken,
    };
  }
}
class SignUpRequestDTO {
  final String name;
  final String surname;
  final String phoneNumber;
  final String salonName;
  final String email;
  final String password;

  const SignUpRequestDTO({
    required this.name,
    required this.surname,
    required this.phoneNumber,
    required this.salonName,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'name':name,
      'surname':surname,
      'phoneNumber':phoneNumber,
      'salonName':salonName,
      'email':email,
      'password':password,
    };
  }
}
class VerifyCodeRequestDTO {
  final String email;
  final String verifyCode;

  const VerifyCodeRequestDTO({
    required this.email,
    required this.verifyCode,
  });

  Map<String, dynamic> toJson() {
    return {
      'email':email,
      'verifyCode':verifyCode,
    };
  }
}

class ForgotPasswordRequestDTO {
  final String email;

  const ForgotPasswordRequestDTO({required this.email});

  Map<String, dynamic> toJson() {
    return {
      'email': email,
    };
  }
}

class ResetPasswordRequestDTO {
  final String resetHash;
  final String newPassword;

  const ResetPasswordRequestDTO({
    required this.resetHash,
    required this.newPassword,
  });

  Map<String, dynamic> toJson() {
    return {
      'resetHash': resetHash,
      'newPassword': newPassword,
    };
  }
}
