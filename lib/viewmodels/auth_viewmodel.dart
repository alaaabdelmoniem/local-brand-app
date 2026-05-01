import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;
import '../models/user.dart';

class AuthException implements Exception {
  final String message;
  final bool isAlreadyRegistered;
  final bool isRateLimit;

  AuthException(
    this.message, {
    this.isAlreadyRegistered = false,
    this.isRateLimit = false,
  });

  @override
  String toString() => message;
}

class AuthViewModel extends ChangeNotifier {
  final _supabase = sb.Supabase.instance.client;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  User? _currentUser;
  User? get currentUser => _currentUser;

  bool get isAuthenticated => _currentUser != null;

  AuthViewModel() {
    _init();
  }

  void _init() {
    final session = _supabase.auth.currentSession;
    if (session != null) {
      _currentUser = User.fromSupabase(session.user);
    }

    _supabase.auth.onAuthStateChange.listen((data) {
      final session = data.session;
      if (session != null) {
        _currentUser = User.fromSupabase(session.user);
      } else {
        _currentUser = null;
      }
      notifyListeners();
    });
  }

  Future<void> signIn(String email, String password) async {
    _setLoading(true);
    try {
      await _supabase.auth.signInWithPassword(email: email, password: password);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> signUp(
    String email,
    String password,
    String fullName, {
    String? role,
    String? brandName,
  }) async {
    _setLoading(true);
    try {
      final userData = <String, dynamic>{'full_name': fullName};
      if (role != null) userData['role'] = role;
      if (brandName != null && brandName.isNotEmpty)
        userData['brand_names'] = [brandName];

      await _supabase.auth.signUp(
        email: email,
        password: password,
        data: userData,
      );
    } on sb.AuthException catch (e) {
      _setLoading(false);
      if (e.message.contains('User already registered') ||
          e.message.contains('already exists')) {
        throw AuthException(
          'Email already registered. Check your email for confirmation link.',
          isAlreadyRegistered: true,
        );
      }
      if (e.message.contains('over_email_send_rate')) {
        throw AuthException(
          'Too many attempts. Please wait a few minutes.',
          isRateLimit: true,
        );
      }
      rethrow;
    } catch (e) {
      _setLoading(false);
      rethrow;
    }
  }

  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  Future<void> resendConfirmationEmail(String email) async {
    _setLoading(true);
    try {
      await _supabase.auth.resend(type: sb.OtpType.signup, email: email);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> registerBrand(String brandName) async {
    if (_currentUser == null) return;

    final updatedBrands = List<String>.from(_currentUser!.brandNames)
      ..add(brandName);

    try {
      await _supabase.auth.updateUser(
        sb.UserAttributes(data: {'brand_names': updatedBrands}),
      );
      // Local state will be updated via onAuthStateChange listener
    } catch (e) {
      debugPrint('Error registering brand: $e');
    }
  }

  void _setLoading(bool val) {
    _isLoading = val;
    notifyListeners();
  }
}
