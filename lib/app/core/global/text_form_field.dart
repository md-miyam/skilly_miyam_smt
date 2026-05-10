import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../const/app_colors.dart';
import 'custom_text.dart';

class GlobalTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;

  // Label/Heading
  final String? labelText;
  final bool isMandatory;

  // Input type & restrictions
  final TextInputType keyboardType;
  final bool isDigitOnly;
  final bool noSpecialCharacters;

  // Visibility / password
  final bool isHidden;
  final Widget? customVisibilityOnIcon;
  final Widget? customVisibilityOffIcon;

  // Suffix / Prefix
  final Widget? prefixIcon;
  final Widget? suffixIcon; // overrides visibility toggle if provided

  // Validation
  final String? Function(String?)? validator;
  final AutovalidateMode? autovalidateMode;

  // Read only
  final bool readOnly;

  // Colors
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? fillColor;

  // Shape
  final double borderRadius;
  final Color? borderColor;
  final int maxLines;

  const GlobalTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.labelText,
    this.isMandatory = false,
    this.keyboardType = TextInputType.text,
    this.isDigitOnly = false,
    this.noSpecialCharacters = false,
    this.isHidden = false,
    this.customVisibilityOnIcon,
    this.customVisibilityOffIcon,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.autovalidateMode,
    this.readOnly = false,
    this.activeColor,
    this.inactiveColor,
    this.fillColor,
    this.borderRadius = 100,
    this.borderColor,
    this.maxLines = 1,
  });

  @override
  State<GlobalTextField> createState() => _GlobalTextFieldState();
}

class _GlobalTextFieldState extends State<GlobalTextField> {
  late bool _obscureText;

  // resolved colors — theme-aware
  Color _resolvedActiveColor(BuildContext context) =>
      widget.activeColor ?? AppColors.getBlackColor(context);

  Color _resolvedInactiveColor(BuildContext context) =>
      widget.inactiveColor ?? AppColors.getHintTextColor(context).withValues(alpha: 0.25);

  // Color _resolvedFillColor(BuildContext context) => widget.readOnly
  //     ? Colors.grey.withValues(alpha: 0.05)
  //     : (widget.fillColor ?? AppColors.getInputFillColor(context));

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isHidden;
  }

  List<TextInputFormatter> get _inputFormatters {
    final formatters = <TextInputFormatter>[];

    if (widget.isDigitOnly) {
      formatters.add(FilteringTextInputFormatter.digitsOnly);
    } else if (widget.noSpecialCharacters) {
      // allows letters, digits, and spaces only
      formatters.add(
        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9 ]')),
      );
    }

    return formatters;
  }

  Widget? _buildSuffixIcon(BuildContext context) {
    // If a custom suffix is explicitly passed, use it (overrides toggle)
    if (widget.suffixIcon != null) return widget.suffixIcon;

    // If it's a hidden/password field, show toggle
    if (widget.isHidden) {
      return Padding(
        padding: EdgeInsets.only(right: 12.w),
        child: GestureDetector(
          onTap: () => setState(() => _obscureText = !_obscureText),
          child: _obscureText
              ? (widget.customVisibilityOffIcon ??
                    Icon(
                      Icons.visibility_off_outlined,
                      color: _resolvedInactiveColor(context),
                      size: 20.sp,
                    ))
              : (widget.customVisibilityOnIcon ??
                    Icon(
                      Icons.visibility_outlined,
                      color: _resolvedInactiveColor(context),
                      size: 20.sp,
                    )),
        ),
      );
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // ── Label row ──────────────────────────────────────────────
        if (widget.labelText != null) ...[
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              normalText(
                context: context,
                text: widget.labelText!,
                fontWeight: FontWeight.w600,
                color: widget.readOnly ? Colors.grey : AppColors.getBlackColor(context),
              ),
              if (widget.isMandatory) ...[
                SizedBox(width: 2.w),
                smallText(
                  context: context,
                  text: '*',
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ],
            ],
          ),
          SizedBox(height: 10.h),
        ],

        // ── Field ───────────────────────────────────────────────────
        TextFormField(
          controller: widget.controller,
          readOnly: widget.readOnly,
          keyboardType: widget.keyboardType,
          obscureText: _obscureText,
          maxLines: widget.isHidden ? 1 : widget.maxLines,
          inputFormatters: _inputFormatters,
          cursorColor: AppColors.getBlackColor(context),
          style: GoogleFonts.spaceGrotesk(
            color: widget.readOnly ? Colors.grey : AppColors.getBlackColor(context),
            fontWeight: FontWeight.w400,
            fontSize: 16.sp,
          ),
          decoration: InputDecoration(
            hintText: widget.hintText,
            prefixIcon: widget.prefixIcon,
            suffixIcon: _buildSuffixIcon(context),
            hintStyle: GoogleFonts.spaceGrotesk(
              color: _resolvedInactiveColor(context),
              fontWeight: FontWeight.w400,
              fontSize: 16.sp,
            ),
            //fillColor: _resolvedFillColor(context),
            filled: true,
            contentPadding: EdgeInsets.symmetric(
              vertical: 12.h,
              horizontal: 18.w,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: widget.borderColor ?? _resolvedInactiveColor(context), width: 1.35),
              borderRadius: BorderRadius.circular(widget.borderRadius.r),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: widget.borderColor ?? _resolvedActiveColor(context), width: 1.35),
              borderRadius: BorderRadius.circular(widget.borderRadius.r),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.red, width: 0.8),
              borderRadius: BorderRadius.circular(widget.borderRadius.r),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.red, width: 1),
              borderRadius: BorderRadius.circular(widget.borderRadius.r),
            ),
            disabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: const Color.fromARGB(255, 136, 7, 7).withValues(alpha: 0.15),
                width: 0.8,
              ),
              borderRadius: BorderRadius.circular(widget.borderRadius.r),
            ),
          ),
          validator: widget.validator,
          autovalidateMode: widget.autovalidateMode,
        ),
      ],
    );
  }
}

/*

// 1. Basic text field
GlobalTextField(
  controller: nameController,
  hintText: 'Enter your name',
  labelText: 'Full Name',
  isMandatory: true,
),

// 2. Email field
GlobalTextField(
  controller: emailController,
  hintText: 'example@mail.com',
  labelText: 'Email',
  isMandatory: true,
  keyboardType: TextInputType.emailAddress,
  validator: (val) => val!.isEmpty ? 'Email is required' : null,
),

// 3. Password field with default toggle icons
GlobalTextField(
  controller: passwordController,
  hintText: 'Enter password',
  labelText: 'Password',
  isMandatory: true,
  isHidden: true,
),

// 4. Password field with custom icons
GlobalTextField(
  controller: passwordController,
  hintText: 'Enter password',
  labelText: 'Password',
  isHidden: true,
  customVisibilityOnIcon: Icon(Icons.eye, color: Colors.blue),
  customVisibilityOffIcon: Icon(Icons.eye_slash, color: Colors.grey),
),

// 5. Digit only (e.g. OTP / phone)
GlobalTextField(
  controller: phoneController,
  hintText: '01XXXXXXXXX',
  labelText: 'Phone Number',
  isMandatory: true,
  keyboardType: TextInputType.phone,
  isDigitOnly: true,
),

// 6. No special characters (e.g. username)
GlobalTextField(
  controller: usernameController,
  hintText: 'Enter username',
  labelText: 'Username',
  noSpecialCharacters: true,
),

// 7. Read-only display field
GlobalTextField(
  controller: emailController,
  hintText: '',
  labelText: 'Registered Email',
  readOnly: true,
),

// 8. Custom active color
GlobalTextField(
  controller: searchController,
  hintText: 'Search...',
  activeColor: Colors.deepPurple,
  prefixIcon: Icon(Icons.search),
),

// 9. Multi-line notes field
GlobalTextField(
  controller: notesController,
  hintText: 'Write your notes here...',
  labelText: 'Notes',
  maxLines: 4,
  borderRadius: 16,
),
*/
