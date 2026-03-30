import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/theme_app.dart';

class CustomTextField extends StatefulWidget {
  final String title;
  final String hintText;
  final bool? isPassword;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    required this.title,
    required this.hintText,
    this.isPassword,
    this.suffixIcon,
    this.controller,
    this.keyboardType,
    this.validator,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _isPasswordVisible;
  late TextEditingController _localController;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _isPasswordVisible = !(widget.isPassword ?? false);
    _localController = widget.controller ?? TextEditingController();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _localController.dispose();
    }
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool obscureText =
        (widget.isPassword ?? false) && !_isPasswordVisible;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 32.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: TextStyle(fontSize: 15.sp, color: ThemeApp.blackColorApp),
          ),
          SizedBox(height: 10.h),
          SizedBox(
            height: 50.h,
            child: Container(
              decoration: BoxDecoration(
                color: ThemeApp.yellowColorApp.withOpacity(0.5),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: TextFormField(
                controller: _localController,
                focusNode: _focusNode,
                keyboardType: widget.keyboardType ?? TextInputType.text,
                obscureText: obscureText,
                validator: widget.validator,
                style: TextStyle(fontSize: 14.sp, color: Colors.black),
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  hintStyle: TextStyle(
                    color: ThemeApp.brownColorApp.withOpacity(0.3),
                    fontSize: 13.sp,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 12.h,
                  ),
                  suffixIcon: widget.isPassword != null
                      ? GestureDetector(
                          onTap: () {
                            setState(() {
                              _isPasswordVisible = !_isPasswordVisible;
                            });
                          },
                          child: Icon(
                            _isPasswordVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: ThemeApp.pinkColorApp,
                            size: 20.sp,
                          ),
                        )
                      : widget.suffixIcon,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
