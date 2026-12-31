import 'dart:math' as math;

import 'package:instagram/constants/constants.dart';
import 'package:instagram/screens/login_screen.dart';
import 'package:instagram/widgets/custom_text_form_field.dart';
import 'package:material_ui/material_ui.dart';

/// Immutable container for validated sign-up form values.
class SignUpFormData {
  final String fullName;
  final String username;
  final String email;
  final String password;

  const SignUpFormData({
    required this.fullName,
    required this.username,
    required this.email,
    required this.password,
  });
}

class SignUpScreen extends StatefulWidget {
  /// Optional submission hook for connecting a backend registration service.
  final Future<void> Function(SignUpFormData data)? onSubmit;

  const SignUpScreen({super.key, this.onSubmit});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  static const double _topBannerHeight = 112;
  static const int _minFullNameLength = 2;
  static const int _minUsernameLength = 3;
  static const int _maxUsernameLength = 30;
  static const int _minPasswordLength = 8;

  static final RegExp _whitespacePattern = RegExp(r'\s+');
  static final RegExp _usernameAllowedPattern = RegExp(r'^[a-zA-Z0-9._]+$');
  static final RegExp _emailPattern = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isPasswordObscure = true;
  bool _isConfirmPasswordObscure = true;
  bool _agreedToTerms = false;
  bool _isSubmitting = false;
  bool _hasAttemptedSubmit = false;

  @override
  void initState() {
    super.initState();
    _usernameController.addListener(_formatUsernameInput);
    _emailController.addListener(_formatEmailInput);
    _passwordController.addListener(_handlePasswordChanged);
  }

  @override
  void dispose() {
    _usernameController.removeListener(_formatUsernameInput);
    _emailController.removeListener(_formatEmailInput);
    _passwordController.removeListener(_handlePasswordChanged);
    _fullNameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _formatUsernameInput() {
    _sanitizeController(
      _usernameController,
      (text) => text.replaceAll(_whitespacePattern, '').toLowerCase(),
    );
  }

  void _formatEmailInput() {
    _sanitizeController(
      _emailController,
      (text) => text.replaceAll(_whitespacePattern, ''),
    );
  }

  void _sanitizeController(
    TextEditingController controller,
    String Function(String text) transform,
  ) {
    final value = controller.value;
    if (value.composing.isValid && !value.composing.isCollapsed) {
      return;
    }

    final sanitized = transform(value.text);
    if (sanitized == value.text) {
      return;
    }

    final baseOffset = value.selection.isValid && value.selection.baseOffset >= 0
        ? math.min(value.selection.baseOffset, value.text.length)
        : value.text.length;
    final sanitizedPrefix = transform(value.text.substring(0, baseOffset));
    final newOffset = sanitizedPrefix.length.clamp(0, sanitized.length);

    controller.value = value.copyWith(
      text: sanitized,
      selection: TextSelection.collapsed(offset: newOffset),
      composing: TextRange.empty,
    );
  }

  void _handlePasswordChanged() {
    if (_hasAttemptedSubmit && _confirmPasswordController.text.isNotEmpty) {
      _formKey.currentState?.validate();
    }
  }

  String? _validateFullName(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Please enter your full name';
    }
    if (trimmed.length < _minFullNameLength) {
      return 'Name must be at least $_minFullNameLength characters';
    }
    return null;
  }

  String? _validateUsername(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Please enter a username';
    }
    if (trimmed.length < _minUsernameLength ||
        trimmed.length > _maxUsernameLength) {
      return 'Username must be $_minUsernameLength-$_maxUsernameLength characters';
    }
    if (!_usernameAllowedPattern.hasMatch(trimmed)) {
      return 'Use letters, numbers, . or _ only';
    }
    if (trimmed.startsWith('.') || trimmed.endsWith('.')) {
      return 'Cannot start or end with a period';
    }
    if (trimmed.contains('..')) {
      return 'Cannot contain consecutive periods';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Please enter your email';
    }
    if (!_emailPattern.hasMatch(trimmed)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    final password = value ?? '';
    if (password.isEmpty) {
      return 'Please enter a password';
    }
    if (password.trim().isEmpty) {
      return 'Password cannot be only spaces';
    }
    if (password.length < _minPasswordLength) {
      return 'Must be at least $_minPasswordLength characters';
    }
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    final confirmPassword = value ?? '';
    if (confirmPassword.isEmpty) {
      return 'Please confirm your password';
    }
    if (confirmPassword != _passwordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  Future<void> _submitForm() async {
    if (_isSubmitting) {
      return;
    }

    FocusScope.of(context).unfocus();

    if (!_hasAttemptedSubmit) {
      setState(() {
        _hasAttemptedSubmit = true;
      });
    }

    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      return;
    }

    final formData = SignUpFormData(
      fullName: _fullNameController.text.trim().replaceAll(
        _whitespacePattern,
        ' ',
      ),
      username: _usernameController.text.trim().toLowerCase(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    setState(() {
      _isSubmitting = true;
    });

    try {
      await _performSignUp(formData);
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  /// Separated submission handler ready for backend registration integration.
  Future<void> _performSignUp(SignUpFormData data) async {
    if (widget.onSubmit != null) {
      await widget.onSubmit!(data);
      return;
    }

    // Brief delay to display the loading state without faking registration.
    await Future<void>.delayed(const Duration(milliseconds: 500));

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: secondaryBackgroundColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: pinkColor, width: 1),
          ),
          content: const Text(
            'Form validated. Backend registration is not connected yet.',
            style: TextStyle(
              fontFamily: 'GM',
              fontSize: 14,
              color: whiteColor,
            ),
          ),
        ),
      );
  }

  void _navigateToSignIn() {
    if (_isSubmitting) {
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [gradientStartColor, gradientEndColor],
        ),
      ),
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.translucent,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            bottom: false,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final minSheetHeight = math.max<double>(
                  0,
                  constraints.maxHeight - _topBannerHeight,
                );

                return SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: Column(
                    children: [
                      _buildTopBanner(),
                      _buildFormContainer(context, minSheetHeight),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBanner() {
    return const SizedBox(
      height: _topBannerHeight,
      width: double.infinity,
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Image(
            image: AssetImage('assets/images/rocket.png'),
            fit: BoxFit.contain,
            semanticLabel: 'Rocket illustration',
          ),
        ),
      ),
    );
  }

  Widget _buildFormContainer(BuildContext context, double minHeight) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: minHeight),
      decoration: const BoxDecoration(
        color: darkBackgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              28,
              32,
              28,
              28 + bottomInset,
            ),
            child: Form(
              key: _formKey,
              autovalidateMode: _hasAttemptedSubmit
                  ? AutovalidateMode.onUserInteraction
                  : AutovalidateMode.disabled,
              child: AutofillGroup(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 28),
                    AbsorbPointer(
                      absorbing: _isSubmitting,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildFormFields(),
                          const SizedBox(height: 16),
                          _buildTermsCheckbox(),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildSubmitButton(context),
                    const SizedBox(height: 28),
                    const Divider(
                      color: secondaryBackgroundColor,
                      thickness: 1,
                    ),
                    const SizedBox(height: 18),
                    _buildSignInPrompt(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return const Column(
      children: [
        Image(
          image: AssetImage('assets/images/moodinger_logo.png'),
          height: 32,
          fit: BoxFit.contain,
          semanticLabel: 'Moodinger logo',
        ),
        SizedBox(height: 18),
        Text(
          'Create Account',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'GB',
            fontSize: 24,
            color: whiteColor,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Sign up to see photos and videos from your friends.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'GR',
            fontSize: 14,
            color: lightGreyColor,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildFormFields() {
    return Column(
      children: [
        CustomTextFormField(
          controller: _fullNameController,
          autofillHints: const [AutofillHints.name],
          autocorrect: false,
          labelText: 'Full Name',
          hintText: 'Enter your full name',
          keyboardType: TextInputType.name,
          textInputAction: TextInputAction.next,
          validator: _validateFullName,
        ),
        const SizedBox(height: 18),
        CustomTextFormField(
          controller: _usernameController,
          autofillHints: const [AutofillHints.newUsername],
          autocorrect: false,
          enableSuggestions: false,
          labelText: 'Username',
          hintText: 'Choose a username',
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          validator: _validateUsername,
        ),
        const SizedBox(height: 18),
        CustomTextFormField(
          controller: _emailController,
          autofillHints: const [AutofillHints.email],
          autocorrect: false,
          enableSuggestions: false,
          labelText: 'Email Address',
          hintText: 'Enter your email address',
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          validator: _validateEmail,
        ),
        const SizedBox(height: 18),
        CustomTextFormField(
          controller: _passwordController,
          obscureText: _isPasswordObscure,
          autofillHints: const [AutofillHints.newPassword],
          autocorrect: false,
          enableSuggestions: false,
          labelText: 'Password',
          hintText: 'Create a password',
          suffixIcon: IconButton(
            tooltip: _isPasswordObscure ? 'Show password' : 'Hide password',
            icon: Icon(
              _isPasswordObscure ? Icons.visibility_off : Icons.visibility,
              color: whiteColor,
            ),
            onPressed: () {
              setState(() {
                _isPasswordObscure = !_isPasswordObscure;
              });
            },
          ),
          keyboardType: TextInputType.visiblePassword,
          textInputAction: TextInputAction.next,
          validator: _validatePassword,
        ),
        const SizedBox(height: 18),
        CustomTextFormField(
          controller: _confirmPasswordController,
          obscureText: _isConfirmPasswordObscure,
          autofillHints: const [AutofillHints.newPassword],
          autocorrect: false,
          enableSuggestions: false,
          labelText: 'Confirm Password',
          hintText: 'Re-enter your password',
          suffixIcon: IconButton(
            tooltip: _isConfirmPasswordObscure
                ? 'Show confirm password'
                : 'Hide confirm password',
            icon: Icon(
              _isConfirmPasswordObscure
                  ? Icons.visibility_off
                  : Icons.visibility,
              color: whiteColor,
            ),
            onPressed: () {
              setState(() {
                _isConfirmPasswordObscure = !_isConfirmPasswordObscure;
              });
            },
          ),
          keyboardType: TextInputType.visiblePassword,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => _submitForm(),
          validator: _validateConfirmPassword,
        ),
      ],
    );
  }

  Widget _buildTermsCheckbox() {
    return FormField<bool>(
      initialValue: _agreedToTerms,
      validator: (value) {
        if (value != true) {
          return 'Please agree to the Terms of Service and Privacy Policy.';
        }
        return null;
      },
      builder: (fieldState) {
        final hasError = fieldState.hasError;

        void toggleAgreement(bool? nextValue) {
          final isChecked = nextValue ?? !_agreedToTerms;
          setState(() {
            _agreedToTerms = isChecked;
          });
          fieldState.didChange(isChecked);
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => toggleAgreement(!_agreedToTerms),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Checkbox(
                      value: _agreedToTerms,
                      onChanged: toggleAgreement,
                      activeColor: pinkColor,
                      checkColor: whiteColor,
                      side: BorderSide(
                        color: hasError ? Colors.red : lightGreyColor,
                        width: 2,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text.rich(
                        TextSpan(
                          style: TextStyle(
                            fontFamily: 'GR',
                            fontSize: 13,
                            color: lightGreyColor,
                            height: 1.35,
                          ),
                          children: [
                            TextSpan(text: 'I agree to the '),
                            TextSpan(
                              text: 'Terms of Service',
                              style: TextStyle(
                                fontFamily: 'GB',
                                color: whiteColor,
                              ),
                            ),
                            TextSpan(text: ' and '),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: TextStyle(
                                fontFamily: 'GB',
                                color: whiteColor,
                              ),
                            ),
                            TextSpan(text: '.'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (hasError && fieldState.errorText != null)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 12, top: 4),
                child: Text(
                  fieldState.errorText!,
                  style: const TextStyle(
                    fontFamily: 'GM',
                    fontSize: 12,
                    color: Colors.red,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    final baseStyle = Theme.of(context).elevatedButtonTheme.style;
    final buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: pinkColor,
      foregroundColor: whiteColor,
      disabledBackgroundColor: pinkColor.withValues(alpha: 0.65),
      disabledForegroundColor: whiteColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      textStyle: const TextStyle(fontFamily: 'GB', fontSize: 16),
    ).merge(baseStyle);

    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: buttonStyle,
        onPressed: _isSubmitting ? null : _submitForm,
        child: _isSubmitting
            ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: whiteColor,
                ),
              )
            : const Text('Create Account'),
      ),
    );
  }

  Widget _buildSignInPrompt() {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      children: [
        const Text(
          'Already have an account?',
          style: TextStyle(
            fontFamily: 'GB',
            color: lightGreyColor,
            fontSize: 15,
          ),
        ),
        InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: _isSubmitting ? null : _navigateToSignIn,
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Text(
              'Sign In',
              style: TextStyle(
                fontFamily: 'GB',
                color: whiteColor,
                fontSize: 15,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
