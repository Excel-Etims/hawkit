import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // SIGN UP with email verification
  Future<AuthResponse?> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
      );

      // final user = response.user;
      // if (user != null) {
      //   await _supabase.from('profiles').insert({
      //     'id': user.id,
      //     'email': email,
      //     'full_name': fullName,
      //   });
      // }

      // Supabase automatically sends a verification email
      return response;
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // SIGN IN
  Future<AuthResponse?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw Exception('Login failed: No user returned.');
      }

      if (response.user?.emailConfirmedAt == null) {
        throw Exception('Please verify your email before signing in.');
      }

      return response;
    } on AuthException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // UPDATE PROFILE
  Future<void> updateProfile({
    String? phone,
    String? address,
    String? city,
    String? country,
    String? occupation,
    String? avatarUrl,
    String? gender,
    String? state,
    String? lga,
  }) async {
    final user = _supabase.auth.currentUser;
    if (user == null) throw Exception('No user logged in');

    final updates = <String, dynamic>{};
    if (phone != null) updates['phone'] = phone;
    if (address != null) updates['address'] = address;
    if (city != null) updates['city'] = city;
    if (country != null) updates['country'] = country;
    if (occupation != null) updates['occupation'] = occupation;
    if (avatarUrl != null) updates['avatar_url'] = avatarUrl;
    if (gender != null) updates['gender'] = gender;
    if (state != null) updates['state'] = state;
    if (lga != null) updates['lga'] = lga;

    try {
      // await _supabase.from('profiles').update(updates).eq('id', user.id);
    } catch (e) {
      throw Exception('Error updating profile: $e');
    }
  }

  // FETCH PROFILE DATA
  Future<Map<String, dynamic>?> getProfile() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return null;

    try {
      // final data = await _supabase
      //     .from('profiles')
      //     .select()
      //     .eq('id', user.id)
      //     .maybeSingle();
      // return data;
    } catch (e) {
      throw Exception('Error fetching profile: $e');
    }
  }

  // SIGN OUT
  Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
    } catch (e) {
      throw Exception('Error signing out: $e');
    }
  }

  // GET CURRENT USER
  User? get currentUser => _supabase.auth.currentUser;

  SupabaseClient get client => _supabase;

  // CHECK IF EMAIL VERIFIED
  bool isEmailVerified() {
    final user = _supabase.auth.currentUser;
    return user?.emailConfirmedAt != null;
  }

  // SEND PASSWORD RESET LINK
  Future<void> sendPasswordReset(String email) async {
    try {
      await _supabase.auth.resetPasswordForEmail(email);
    } catch (e) {
      throw Exception('Error sending password reset: $e');
    }
  }

  // RESEND VERIFICATION EMAIL
  Future<void> resendVerificationEmail(String email) async {
    try {
      await _supabase.auth.resend(type: OtpType.signup, email: email);
    } catch (e) {
      throw Exception('Error resending verification email: $e');
    }
  }
}
