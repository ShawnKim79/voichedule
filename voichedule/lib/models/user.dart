import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String googleId;
  final String email;
  final String oauthToken;

  const User({
    required this.googleId,
    required this.email,
    required this.oauthToken,
  });

  @override
  List<Object> get props => [googleId, email, oauthToken];
}
