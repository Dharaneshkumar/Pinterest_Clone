import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:convert';

class UserProfile {
  final String email;
  final String? firstName;
  final String? lastName;
  final String? imageUrl;
  final String? username;

  UserProfile({
    required this.email,
    this.firstName,
    this.lastName,
    this.imageUrl,
    this.username,
  });

  Map<String, dynamic> toJson() => {
    'email': email,
    'firstName': firstName,
    'lastName': lastName,
    'imageUrl': imageUrl,
    'username': username,
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      email: json['email'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      imageUrl: json['imageUrl'],
      username: json['username'],
    );
  }
  
  String get initials {
    if (firstName != null && firstName!.isNotEmpty) {
      return firstName![0].toUpperCase();
    }
    if (username != null && username!.isNotEmpty) {
      return username![0].toUpperCase();
    }
    return email.isNotEmpty ? email[0].toUpperCase() : 'U';
  }
}

class AuthService {
  final SharedPreferences _prefs;

  AuthService(this._prefs);

  // Check if user is signed in
  bool get isSignedIn => _prefs.getBool('isSignedIn') ?? false;

  // Get current user
  UserProfile? get currentUser {
    final userJson = _prefs.getString('currentUser');
    if (userJson == null) return null;
    try {
      return UserProfile.fromJson(jsonDecode(userJson));
    } catch (e) {
      return null;
    }
  }

  // Sign in user
  Future<void> signIn(UserProfile user) async {
    await _prefs.setBool('isSignedIn', true);
    await _prefs.setString('currentUser', jsonEncode(user.toJson()));
  }

  // Sign out user
  Future<void> signOut() async {
    await _prefs.setBool('isSignedIn', false);
    await _prefs.remove('currentUser');
  }
}

// Provider for AuthService
final authServiceProvider = Provider<AuthService>((ref) {
  throw UnimplementedError('AuthService must be overridden in main.dart');
});

// Provider for auth state
final authStateProvider = StateProvider<bool>((ref) {
  final authService = ref.watch(authServiceProvider);
  return authService.isSignedIn;
});
