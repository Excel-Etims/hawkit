import 'package:flutter/material.dart';
import 'package:hawkit/Auth/auth_service.dart';
import 'package:hawkit/SignIn_SignUp/sign_up.dart';
import 'package:hawkit/Widgets/widgets.dart';
import 'package:hawkit/pages/homepage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignInDialog extends StatefulWidget {
  const SignInDialog({super.key});

  @override
  State<SignInDialog> createState() => _SignInDialogState();
}

class _SignInDialogState extends State<SignInDialog> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isPasswordVisible = false;
  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  /// HANDLE LOGIN
  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    final authService = AuthService();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    setState(() => isLoading = true);

    try {
      // Attempt sign-in with entered credentials
      final response = await authService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = response?.user;

      // If user exists but hasn’t verified email
      if (user != null && user.emailConfirmedAt == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Please verify your email before logging in. Check your inbox.',
            ),
            backgroundColor: Colors.orange,
          ),
        );
        await authService.signOut();
        setState(() => isLoading = false);
        return;
      }

      // Proceed to homepage if verified
      if (user != null) {
        if (!mounted) return;
        Navigator.pop(context);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Homepage()),
        );
      }
    } on AuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Auth Error: ${e.message}')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const Text(
                      'Log In to Hawkit',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Login to enjoy all amazing features on Hawkit',
                      style: TextStyle(fontSize: 10),
                    ),
                    const SizedBox(height: 20),

                    // ---------------- EMAIL ----------------
                    TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.person),
                        hintText: 'Email Address',
                        hintStyle: const TextStyle(fontSize: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey[200],
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!value.contains('@')) {
                          return 'Please enter a valid email address';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // ---------------- PASSWORD ----------------
                    TextFormField(
                      controller: passwordController,
                      obscureText: !isPasswordVisible,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.lock),
                        hintText: 'Password',
                        hintStyle: const TextStyle(fontSize: 10),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isPasswordVisible = !isPasswordVisible;
                            });
                          },
                          icon: Icon(
                            isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey[200],
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Password cannot be empty';
                        } else if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 15),

                    // ---------------- LOGIN BUTTON ----------------
                    ReusableButton(
                      text: isLoading ? 'Logging In...' : 'LOG IN',
                      onTap: isLoading ? null : _handleLogin,
                    ),

                    const SizedBox(height: 5),

                    // ---------------- FORGOT PASSWORD ----------------
                    TextButton(
                      onPressed: () {
                        // TODO: You can open a reset password dialog here
                      },
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(fontSize: 10),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Don’t have an account yet?',
                      style: TextStyle(fontSize: 10),
                    ),
                    const SizedBox(height: 20),

                    // ---------------- SIGN UP ----------------
                    ReusableBut(
                      text: 'SIGN UP NOW',
                      onTap: () {
                        Navigator.pop(context);
                        showDialog(
                          context: context,
                          builder: (_) => const SignUpDialog(),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ---------------- CLOSE BUTTON ----------------
          Positioned(
            top: 8,
            right: 8,
            child: CircleAvatar(
              radius: 14,
              backgroundColor: Colors.red,
              child: IconButton(
                padding: EdgeInsets.zero,
                iconSize: 16,
                icon: const Icon(Icons.close, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
