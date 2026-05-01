import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme.dart';
import '../../viewmodels/auth_viewmodel.dart';

class RegisterBrandView extends StatefulWidget {
  const RegisterBrandView({super.key});

  @override
  State<RegisterBrandView> createState() => _RegisterBrandViewState();
}

class _RegisterBrandViewState extends State<RegisterBrandView> {
  final _formKey = GlobalKey<FormState>();
  final _brandNameController = TextEditingController();
  final _brandDescriptionController = TextEditingController();
  final _emailController = TextEditingController();
  final _codeController = TextEditingController();
  String _selectedCategory = 'Fashion';
  int _currentStep = 1;
  bool _codeSent = false;

  final List<String> _categories = ['Fashion', 'Beauty', 'Home', 'Jewelry', 'Accessories'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Register Brand', style: TextStyle(fontFamily: 'Playfair Display', fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.white,
        foregroundColor: AppTheme.dark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (_currentStep > 1) {
              setState(() => _currentStep--);
            } else {
              Navigator.pop(context);
            }
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProgressHeader(),
            const SizedBox(height: 32),
            if (_currentStep == 1) _buildStep1(),
            if (_currentStep == 2) _buildStep2(),
            if (_currentStep == 3) _buildStep3(),
          ],
        ),
      ),
    );
  }

  Widget _buildStep1() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Brand Identity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.dark)),
          const SizedBox(height: 8),
          const Text('Tell us about your local brand to get started.', style: TextStyle(color: AppTheme.gray, fontSize: 14)),
          const SizedBox(height: 24),
          _buildLabel('Brand Name'),
          _buildTextField(_brandNameController, 'e.g. Cairo Chic', Icons.store_outlined),
          const SizedBox(height: 20),
          _buildLabel('Category'),
          _buildDropdown(),
          const SizedBox(height: 20),
          _buildLabel('Brand Story / Description'),
          _buildTextField(_brandDescriptionController, 'Describe your brand\'s unique style...', Icons.description_outlined, maxLines: 4),
          const SizedBox(height: 32),
          _buildTermsCheckbox(),
          const SizedBox(height: 40),
          _buildNextButton('Continue to Verification', () {
            if (_formKey.currentState!.validate()) {
              setState(() => _currentStep = 2);
            }
          }),
        ],
      ),
    );
  }

  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Verification', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.dark)),
        const SizedBox(height: 8),
        const Text('Please verify your business email to continue.', style: TextStyle(color: AppTheme.gray, fontSize: 14)),
        const SizedBox(height: 24),
        _buildLabel('Business Email'),
        _buildTextField(_emailController, 'owner@example.com', Icons.email_outlined, keyboardType: TextInputType.emailAddress),
        const SizedBox(height: 12),
        if (!_codeSent)
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                if (_emailController.text.isNotEmpty) {
                  setState(() => _codeSent = true);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Verification link sent to your email!')));
                }
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: const BorderSide(color: AppTheme.pink),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Send Verification Link', style: TextStyle(color: AppTheme.pink, fontWeight: FontWeight.bold)),
            ),
          )
        else ...[
          const SizedBox(height: 12),
          _buildLabel('Enter Verification Code'),
          _buildTextField(_codeController, '6-digit code', Icons.lock_outline, keyboardType: TextInputType.number),
          const SizedBox(height: 8),
          const Text('Check your email for the code.', style: TextStyle(color: AppTheme.gray, fontSize: 12)),
        ],
        const SizedBox(height: 40),
        _buildNextButton('Review & Launch', () {
          if (_codeSent && _codeController.text.isNotEmpty) {
            setState(() => _currentStep = 3);
          } else if (!_codeSent) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please verify your email first')));
          } else {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter the verification code')));
          }
        }),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Ready to Launch!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.dark)),
        const SizedBox(height: 8),
        const Text('Review your details before going live.', style: TextStyle(color: AppTheme.gray, fontSize: 14)),
        const SizedBox(height: 24),
        _buildReviewItem('Brand Name', _brandNameController.text),
        _buildReviewItem('Category', _selectedCategory),
        _buildReviewItem('Email', _emailController.text),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.green.withOpacity(0.05), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.green.withOpacity(0.2))),
          child: const Row(
            children: [
              Icon(Icons.verified_user_outlined, color: Colors.green),
              SizedBox(width: 12),
              Expanded(child: Text('Your business email has been verified.', style: TextStyle(color: Colors.green, fontSize: 13))),
            ],
          ),
        ),
        const SizedBox(height: 40),
        _buildSubmitButton(context),
      ],
    );
  }

  Widget _buildReviewItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: AppTheme.gray, fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(value.isEmpty ? 'Not provided' : value, style: const TextStyle(color: AppTheme.dark, fontSize: 15, fontWeight: FontWeight.w500)),
          const Divider(height: 24),
        ],
      ),
    );
  }

  Widget _buildProgressHeader() {
    return Row(
      children: [
        _progressStep('1', 'Details', isActive: _currentStep >= 1),
        _progressLine(isActive: _currentStep >= 2),
        _progressStep('2', 'Verification', isActive: _currentStep >= 2),
        _progressLine(isActive: _currentStep >= 3),
        _progressStep('3', 'Launch', isActive: _currentStep >= 3),
      ],
    );
  }

  Widget _progressStep(String num, String label, {bool isActive = false}) {
    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: isActive ? AppTheme.pink : AppTheme.grayLight,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(num, style: TextStyle(color: isActive ? AppTheme.white : AppTheme.gray, fontWeight: FontWeight.bold, fontSize: 13)),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: isActive ? AppTheme.pink : AppTheme.gray, fontSize: 10, fontWeight: isActive ? FontWeight.bold : FontWeight.normal)),
      ],
    );
  }

  Widget _progressLine({bool isActive = false}) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.only(left: 8, right: 8, bottom: 14),
        color: isActive ? AppTheme.pink : AppTheme.grayLight,
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppTheme.dark)),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint, IconData icon, {int maxLines = 1, TextInputType? keyboardType}) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2)),
        ],
      ),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: AppTheme.gray, size: 20),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.grayLight, width: 1.5)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.grayLight, width: 1.5)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppTheme.pink, width: 1.5)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        validator: (value) => value == null || value.isEmpty ? 'This field is required' : null,
      ),
    );
  }

  Widget _buildDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.grayLight, width: 1.5),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedCategory,
          isExpanded: true,
          items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
          onChanged: (val) => setState(() => _selectedCategory = val!),
        ),
      ),
    );
  }

  Widget _buildTermsCheckbox() {
    return Row(
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: true,
            onChanged: (v) {},
            activeColor: AppTheme.pink,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Text(
            'I agree to the Terms & Conditions and Seller Agreement.',
            style: TextStyle(color: AppTheme.gray, fontSize: 13),
          ),
        ),
      ],
    );
  }

  Widget _buildNextButton(String label, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Simulate registration
          context.read<AuthViewModel>().registerBrand(_brandNameController.text);
          
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 20),
                  const Text('🚀', style: TextStyle(fontSize: 50)),
                  const SizedBox(height: 20),
                  const Text('Launching Your Brand!', style: TextStyle(fontFamily: 'Playfair Display', fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  const Text(
                    'Your brand registration is complete. Welcome to the creator community!',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppTheme.gray, fontSize: 14),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context); // Close dialog
                        Navigator.pop(context); // Go back to Profile
                      },
                      child: const Text('Go to Profile'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          backgroundColor: AppTheme.dark,
        ),
        child: const Text('Launch Brand 🚀', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.white)),
      ),
    );
  }
}
