import 'package:instagram/constants/constants.dart';
import 'package:instagram/screens/main_screen.dart';
import 'package:instagram/screens/sign_up_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:instagram/widgets/custom_text_form_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isObscure = true; // برای مخفی/نمایان کردن پسورد

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const MainScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [gradientStartColor, gradientEndColor],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          children: [
            // تصویر موشک - ثابت در پس‌زمینه
            _getImageContainer(),
            // محتوای قابل اسکرول
            SingleChildScrollView(
              child: Column(
                children: [
                  // فضای خالی بالا (نصف صفحه) برای نمایش موشک
                  SizedBox(height: screenHeight * 0.5),
                  // باکس فرم پایین
                  _getContainerBox(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getImageContainer() {
    return Positioned(
      left: 0,
      right: 0,
      top: 70,
      bottom: 0,
      child: Column(
        children: [
          Expanded(child: Image(image: AssetImage('assets/images/rocket.png'))),
          Expanded(child: Container()),
        ],
      ),
    );
  }

  Widget _getContainerBox() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: darkBackgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 50),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Sign in to ',
                  style: TextStyle(color: whiteColor, fontSize: 20),
                ),
                Image(image: AssetImage('assets/images/mood.png')),
              ],
            ),
            SizedBox(height: 34),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 44),
              child: CustomTextFormField(
                controller: _emailController,
                autofillHints: const [AutofillHints.email],
                labelText: 'Email',
                hintText: 'Enter Your Email',
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!RegExp(
                    r'^[\w\.-]+@[\w\.-]+\.\w{2,}$',
                  ).hasMatch(value.trim())) {
                    return 'Email format is incorrect';
                  }
                  return null;
                },
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 44),
              child: CustomTextFormField(
                controller: _passwordController,
                obscureText: _isObscure,
                autofillHints: const [AutofillHints.password],
                autocorrect: false,
                enableSuggestions: false,
                labelText: 'Password',
                hintText: 'Enter Your Password',
                suffixIcon: IconButton(
                  icon: Icon(
                    _isObscure ? Icons.visibility_off : Icons.visibility,
                    color: whiteColor,
                  ),
                  onPressed: () {
                    setState(() {
                      _isObscure = !_isObscure;
                    });
                  },
                ),
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _submitForm(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  return null;
                },
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              height: 46,
              width: 129,
              child: ElevatedButton(
                style: Theme.of(context).elevatedButtonTheme.style,
                onPressed: _submitForm,
                child: Text('Sign in'),
              ),
            ),
            SizedBox(height: 80),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Don\'t have an account? /',
                  style: TextStyle(
                    fontFamily: 'GB',
                    color: Colors.grey[700],
                    fontSize: 16,
                  ),
                ),
                SizedBox(width: 5),
                InkWell(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignUpScreen(),
                      ),
                    );
                  },
                  child: Text(
                    'Sign up',
                    style: TextStyle(
                      fontFamily: 'GB',
                      color: whiteColor,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}
