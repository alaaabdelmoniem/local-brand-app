import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme.dart';
import '../../viewmodels/auth_viewmodel.dart';
import 'login_view.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  String _selectedRole = 'customer'; // 'customer' or 'brand'
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _brandNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();

    return Scaffold(
      backgroundColor: AppTheme.dark,
      body: Column(
        children: [
          _buildHero(),
          Expanded(child: _buildBody(context, auth)),
        ],
      ),
    );
  }

  Widget _buildHero() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(32, 60, 32, 30),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1A1A2E), Color(0xFF0F1020)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              style: const TextStyle(
                fontFamily: 'Playfair Display',
                fontSize: 36,
                color: AppTheme.white,
              ),
              children: [
                const TextSpan(text: 'lo'),
                TextSpan(
                  text: 'k',
                  style: const TextStyle(color: AppTheme.pink),
                ),
                const TextSpan(text: 'al'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Join the community of local fashion.',
            style: TextStyle(color: AppTheme.gray, fontSize: 15, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context, AuthViewModel auth) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: const BoxDecoration(
        color: AppTheme.offWhite,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Create Account',
              style: TextStyle(
                fontFamily: 'Playfair Display',
                fontSize: 24,
                color: AppTheme.dark,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Choose how you want to join',
              style: TextStyle(color: AppTheme.gray, fontSize: 14),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _roleTab('🛍 Customer', 'customer')),
                const SizedBox(width: 8),
                Expanded(child: _roleTab('🏪 Brand Owner', 'brand')),
              ],
            ),
            const SizedBox(height: 20),
            _inputField('Full Name', 'Sara Ahmed', false, _fullNameController),
            const SizedBox(height: 12),
            _inputField('Email', 'sara@email.com', false, _emailController),
            const SizedBox(height: 12),
            _inputField(
              'Password',
              'Min 8 characters',
              true,
              _passwordController,
            ),
            if (_selectedRole == 'brand') ...[
              const SizedBox(height: 12),
              _inputField(
                'Brand Name',
                'e.g. Dazy',
                false,
                _brandNameController,
              ),
            ],
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: auth.isLoading
                    ? null
                    : () async {
                        // Basic validation
                        if (_fullNameController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please enter your full name'),
                            ),
                          );
                          return;
                        }
                        if (_emailController.text.isEmpty ||
                            !RegExp(
                              r'^[^@]+@[^@]+\.[^@]+',
                            ).hasMatch(_emailController.text)) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please enter a valid email'),
                            ),
                          );
                          return;
                        }
                        if (_passwordController.text.length < 6) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Password must be at least 6 characters',
                              ),
                            ),
                          );
                          return;
                        }
                        if (_selectedRole == 'brand' &&
                            _brandNameController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please enter your brand name'),
                            ),
                          );
                          return;
                        }

                        try {
                          final role = _selectedRole == 'brand'
                              ? 'brandOwner'
                              : 'customer';
                          final brandName = _selectedRole == 'brand'
                              ? _brandNameController.text
                              : null;

                          await auth.signUp(
                            _emailController.text,
                            _passwordController.text,
                            _fullNameController.text,
                            role: role,
                            brandName: brandName,
                          );

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Account created! Please check your email to confirm your account.',
                                ),
                                backgroundColor: Colors.green,
                              ),
                            );
                            // Don't navigate immediately - user needs to confirm email
                          }
                        } catch (e) {
                          if (context.mounted) {
                            String errorMessage = e.toString();
                            bool showResendButton = false;

                            // Handle custom AuthException
                            if (e is AuthException) {
                              errorMessage = e.toString();
                              if (e.isAlreadyRegistered || e.isRateLimit) {
                                showResendButton = true;
                              }
                            } else if (errorMessage.contains(
                              'Password should be at least',
                            )) {
                              errorMessage =
                                  'Password is too weak. Please choose a stronger password.';
                            } else if (errorMessage.contains('Invalid email')) {
                              errorMessage =
                                  'Please enter a valid email address.';
                            }

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(errorMessage),
                                backgroundColor: Colors.red,
                                duration: const Duration(seconds: 5),
                                action: showResendButton
                                    ? SnackBarAction(
                                        label: 'Resend',
                                        textColor: Colors.yellow,
                                        onPressed: () async {
                                          try {
                                            await auth.resendConfirmationEmail(
                                              _emailController.text,
                                            );
                                            if (context.mounted) {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                const SnackBar(
                                                  content: Text(
                                                    'Confirmation email sent! Check your inbox.',
                                                  ),
                                                  backgroundColor: Colors.green,
                                                ),
                                              );
                                            }
                                          } catch (err) {
                                            if (context.mounted) {
                                              String msg = err.toString();
                                              if (msg.contains(
                                                'over_email_send_rate',
                                              )) {
                                                msg =
                                                    'Please wait a few minutes before requesting another email.';
                                              }
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(msg),
                                                  backgroundColor: Colors.red,
                                                ),
                                              );
                                            }
                                          }
                                        },
                                      )
                                    : null,
                              ),
                            );
                          }
                        }
                      },
                child: auth.isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Create Account'),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward, size: 18),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 30),
            Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginView()),
                  );
                },
                child: RichText(
                  text: const TextSpan(
                    style: TextStyle(color: AppTheme.gray, fontSize: 14),
                    children: [
                      TextSpan(text: "Already have an account? "),
                      TextSpan(
                        text: 'Sign in',
                        style: TextStyle(
                          color: AppTheme.pink,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _roleTab(String title, String role) {
    final isActive = _selectedRole == role;
    return GestureDetector(
      onTap: () => setState(() => _selectedRole = role),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? AppTheme.pink.withOpacity(0.06) : AppTheme.white,
          border: Border.all(
            color: isActive ? AppTheme.pink : AppTheme.grayLight,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: isActive ? AppTheme.pink : AppTheme.dark,
              fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _inputField(
    String label,
    String hint,
    bool isPassword,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
            color: AppTheme.dark,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          obscureText: isPassword,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: AppTheme.gray),
            filled: true,
            fillColor: AppTheme.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: AppTheme.grayLight,
                width: 1.5,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: AppTheme.grayLight,
                width: 1.5,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppTheme.pink, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
