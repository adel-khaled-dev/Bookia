import 'package:bookia/features/auth/data/models/user.dart';

class Chackotprespons {
  User? data;
  String? message;
  List<dynamic>? error;
  int? status;

  Chackotprespons({this.data, this.message, this.error, this.status});

  factory Chackotprespons.fromJson(Map<String, dynamic> json) {
    return Chackotprespons(
      data: json['data'] == null
          ? null
          : User.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String?,
      error: json['error'] as List<dynamic>?,
      status: json['status'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
    'data': data?.toJson(),
    'message': message,
    'error': error,
    'status': status,
  };
}
