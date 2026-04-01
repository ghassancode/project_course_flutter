import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/widgets/ttf.dart';
import 'package:home_decore_app/core/widgets/custom_button.dart';
import 'package:home_decore_app/core/widgets/social_icon_button.dart';
import 'package:provider/provider.dart';
import 'package:home_decore_app/view/bottom_vav_bar.dart';
import 'package:home_decore_app/core/theme_app.dart';
import '../../providers/auth_provider.dart';

class LoginView extends StatefulWidget {
  LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _emailController = TextEditingController(text: 'user@email.com');
  final _passwordController = TextEditingController(text: 'user123456');
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      bool success = await Provider.of<AuthProvider>(
        context,
        listen: false,
      ).login(_emailController.text, _passwordController.text);

      if (success) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => BottomNav()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login failed. Check credentials.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 36.h),
              Text(
                'Log In',
                style: TextStyle(
                  color: ThemeApp.pinkColorApp,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 50.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.w),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Welcome',
                    style: TextStyle(
                      color: ThemeApp.blackColorApp,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 11.h),
              Padding(
                padding: EdgeInsets.only(left: 32.w),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Please enter your details to proceed.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ),
              SizedBox(height: 67.h),
              CustomTextField(
                controller: _emailController,
                title: 'Username Or Email',
                hintText: 'user@email.com',
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 25.h),
              CustomTextField(
                controller: _passwordController,
                title: 'Password',
                hintText: '••••••••',
                isPassword: true,
                keyboardType: TextInputType.visiblePassword,
              ),
              SizedBox(height: 50.h),
              CustomButton(
                text: authProvider.isLoading ? 'Logging in...' : 'Log In',
                onPressed: authProvider.isLoading
                    ? null
                    : () async {
                        await _login();
                      },
              ),
              SizedBox(height: 15.h),
              TextButton(
                onPressed: () {},
                child: Text(
                  'Forgot Password?',
                  style: TextStyle(
                    color: ThemeApp.blackColorApp,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 40.h),
              Text(
                'or sign up with',
                style: TextStyle(
                  color: ThemeApp.blackColorApp.withOpacity(0.5),
                  fontSize: 12.sp,
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SocialIconButton(
                    imagePath: 'images/Facebook Icon.png',
                    onTap: () {},
                  ),
                  SizedBox(width: 20.w),
                  SocialIconButton(
                    imagePath: 'images/Google Icon.png',
                    onTap: () {},
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              InkWell(
                child: RichText(
                  text: TextSpan(
                    text: "Don't have an account? ",
                    style: TextStyle(
                      color: ThemeApp.blackColorApp,
                      fontSize: 13.sp,
                    ),
                    children: [
                      TextSpan(
                        text: 'Sign Up',
                        style: TextStyle(
                          color: ThemeApp.pinkColorApp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
