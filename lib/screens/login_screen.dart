import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import '../services/auth_service.dart';
import '../services/api_service.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  final AuthService _authService = AuthService();
  bool _isLoading = false;
  bool _obscurePassword = true;

  late String _selectedShift;

  @override
  void initState() {
    super.initState();
    ApiService.resetRedirectFlag();
    _selectedShift = DummyData.shifts.first;
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
  Future<void> _login() async {
    if (_usernameController.text.trim().isEmpty ||
        _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter email and password'),
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await _authService.login(
        email: _usernameController.text.trim(),
        password: _passwordController.text,
      );

      if (!mounted) return;

      debugPrint('Login response: $response');

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OtpScreen(
            email: _usernameController.text.trim(),
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Login failed: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Row(
        children: [
          // Left Green Panel (44% width)
          Expanded(
            flex: 44,
            child: Container(
              color: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
              child: SafeArea(
                child: CustomScrollView(
                  slivers: [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Logo & Header
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.15),
                                  borderRadius: AppRadius.mediumRadius,
                                ),
                                child: const Icon(
                                  Icons.article_outlined,
                                  color: Colors.white,
                                  size: 22,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    DummyData.portalTitle,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    DummyData.buildingName,
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.7),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Spacer(),
                          const SizedBox(height: 24),

                          // Hero Text
                          const Text(
                            DummyData.appTitle,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.medium),
                          Text(
                            DummyData.appDescription,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontSize: 14,
                              height: 1.35,
                            ),
                          ),
                          const Spacer(),
                          const SizedBox(height: 24),

                          // Footer Info
                          Text(
                            DummyData.deviceInfo,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.7),
                              fontSize: 11,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            DummyData.versionInfo,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.7),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Right Sign-in Form (56% width)
          Expanded(
            flex: 56,
            child: Container(
              color: AppColors.background,
              child: Column(
                children: [
                  // Top Header with Language Button
                  Padding(
                    padding: const EdgeInsets.only(
                      top: AppSpacing.extraLarge,
                      right: AppSpacing.screen,
                      left: AppSpacing.screen,
                    ),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.regular,
                          vertical: AppSpacing.small,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: AppRadius.smallRadius,
                          border: Border.all(color: AppColors.border),
                        ),
                        child: const Text(
                          DummyData.languageText,
                          style: TextStyle(
                            color: AppColors.textDark,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Scrollable Form Content
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 48,
                          vertical: AppSpacing.extraLarge,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 440),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                DummyData.signInTitle,
                                style: TextStyle(
                                  color: AppColors.textDark,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                DummyData.signInSubtitle,
                                style: TextStyle(
                                  color: AppColors.textGrey,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.section),

                              // Staff ID or Username
                              const Text(
                                DummyData.usernameLabel,
                                style: AppTextStyles.inputLabel,
                              ),
                              const SizedBox(height: AppSpacing.small),
                              TextField(
                                controller: _usernameController,
                                style: const TextStyle(
                                  color: AppColors.textDark,
                                  fontSize: 14,
                                ),
                                decoration: const InputDecoration(
                                  hintText: DummyData.usernameHint,
                                  hintStyle: TextStyle(
                                    color: AppColors.textGrey,
                                    fontSize: 14,
                                  ),
                                  filled: true,
                                  fillColor: AppColors.surface,
                                  contentPadding: AppSpacing.inputPadding,
                                  border: OutlineInputBorder(
                                    borderRadius: AppRadius.smallRadius,
                                    borderSide: BorderSide(
                                      color: AppColors.border,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: AppRadius.smallRadius,
                                    borderSide: BorderSide(
                                      color: AppColors.border,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: AppRadius.smallRadius,
                                    borderSide: BorderSide(
                                      color: AppColors.primary,
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.large),

                              // Password
                              const Text(
                                DummyData.passwordLabel,
                                style: AppTextStyles.inputLabel,
                              ),
                              const SizedBox(height: AppSpacing.small),
                              TextField(
                                controller: _passwordController,
                                obscureText: _obscurePassword,
                                style: const TextStyle(
                                  color: AppColors.textDark,
                                  fontSize: 14,
                                ),
                                decoration: InputDecoration(
                                  hintText: DummyData.passwordHint,
                                  hintStyle: const TextStyle(
                                    color: AppColors.textGrey,
                                    fontSize: 14,
                                  ),
                                  filled: true,
                                  fillColor: AppColors.surface,
                                  contentPadding: AppSpacing.inputPadding,
                                  border: const OutlineInputBorder(
                                    borderRadius: AppRadius.smallRadius,
                                    borderSide: BorderSide(
                                      color: AppColors.border,
                                    ),
                                  ),
                                  enabledBorder: const OutlineInputBorder(
                                    borderRadius: AppRadius.smallRadius,
                                    borderSide: BorderSide(
                                      color: AppColors.border,
                                    ),
                                  ),
                                  focusedBorder: const OutlineInputBorder(
                                    borderRadius: AppRadius.smallRadius,
                                    borderSide: BorderSide(
                                      color: AppColors.primary,
                                      width: 1.5,
                                    ),
                                  ),
                                  suffixIcon: TextButton(
                                    onPressed: () {
                                      setState(() {
                                        _obscurePassword = !_obscurePassword;
                                      });
                                    },
                                    child: Text(
                                      _obscurePassword
                                          ? DummyData.showPasswordText
                                          : DummyData.hidePasswordText,
                                      style: const TextStyle(
                                        color: AppColors.primary,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.large),

                              // Shift Dropdown
                              const Text(
                                DummyData.shiftLabel,
                                style: AppTextStyles.inputLabel,
                              ),
                              const SizedBox(height: AppSpacing.small),
                              DropdownButtonFormField<String>(
                                initialValue: _selectedShift,
                                icon: const Icon(
                                  Icons.keyboard_arrow_down,
                                  color: AppColors.textGrey,
                                ),
                                dropdownColor: AppColors.surface,
                                style: AppTextStyles.inputText,
                                decoration: const InputDecoration(
                                  filled: true,
                                  fillColor: AppColors.surface,
                                  contentPadding: AppSpacing.inputPadding,
                                  border: OutlineInputBorder(
                                    borderRadius: AppRadius.smallRadius,
                                    borderSide: BorderSide(
                                      color: AppColors.border,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: AppRadius.smallRadius,
                                    borderSide: BorderSide(
                                      color: AppColors.border,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: AppRadius.smallRadius,
                                    borderSide: BorderSide(
                                      color: AppColors.primary,
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                                items: DummyData.shifts.map((shift) {
                                  return DropdownMenuItem<String>(
                                    value: shift,
                                    child: Text(shift),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  if (value != null) {
                                    setState(() {
                                      _selectedShift = value;
                                    });
                                  }
                                },
                              ),
                              const SizedBox(height: AppSpacing.extraLarge),

                              // Sign in Button
                              SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: ElevatedButton(
                                  onPressed: _isLoading ? null : _login,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    elevation: 0,
                                    shape: const RoundedRectangleBorder(
                                      borderRadius: AppRadius.smallRadius,
                                    ),
                                  ),
                                  child: _isLoading
                                      ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                      : const Text(
                                    DummyData.signInButtonText,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.large),

                              // Divider "or"
                              const Row(
                                children: [
                                  Expanded(
                                    child: Divider(
                                      color: AppColors.border,
                                      thickness: 1,
                                    ),
                                  ),
                                  Padding(
                                    padding: AppSpacing.horizontalRegular,
                                    child: Text(
                                      DummyData.dividerText,
                                      style: TextStyle(
                                        color: AppColors.textGrey,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Divider(
                                      color: AppColors.border,
                                      thickness: 1,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.large),

                              // Card Reader Button
                              SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: OutlinedButton(
                                  onPressed: () {},
                                  style: OutlinedButton.styleFrom(
                                    backgroundColor: AppColors.surface,
                                    side: const BorderSide(
                                      color: AppColors.border,
                                    ),
                                    shape: const RoundedRectangleBorder(
                                      borderRadius: AppRadius.smallRadius,
                                    ),
                                  ),
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.contactless_outlined,
                                        color: AppColors.primary,
                                        size: 20,
                                      ),
                                      SizedBox(width: 10),
                                      Text(
                                        DummyData.cardReaderButtonText,
                                        style: TextStyle(
                                          color: AppColors.textDark,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.extraLarge),

                              // Footer Help Text
                              const Center(
                                child: Text(
                                  DummyData.forgotPasswordHelpText,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: AppColors.textGrey,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
