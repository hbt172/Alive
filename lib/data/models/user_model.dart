import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/entities/user_entity.dart';

class UserModel {
  const UserModel({
    required this.id,
    required this.displayName,
    required this.email,
    this.photoUrl,
  });

  factory UserModel.fromFirebaseUser(User user) {
    return UserModel(
      id: user.uid,
      displayName: user.displayName ?? 'User',
      email: user.email ?? '',
      photoUrl: user.photoURL,
    );
  }

  final String id;
  final String displayName;
  final String email;
  final String? photoUrl;

  UserEntity toEntity() {
    return UserEntity(
      id: id,
      displayName: displayName,
      email: email,
      photoUrl: photoUrl,
    );
  }
}
