import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:i_declare/core/global_widgets/custom_text_inter.dart';
import 'package:i_declare/core/utility/app_colors.dart';

class CustomButton extends StatefulWidget {
  final String name;
  final bool isWeight;
  final void Function()? onTap;

  const CustomButton({
    Key? key,
    required this.name,
    required this.isWeight,
    this.onTap,
  }) : super(key: key);

  @override
  _CustomButtonState createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _isPressed = false; // To track button press state

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() {
          _isPressed = true; // Button pressed
        });
      },
      onTapUp: (_) {
        setState(() {
          _isPressed = false; // Button released
        });
        if (widget.onTap != null) {
          widget.onTap!(); // Execute the onTap callback
        }
      },
      onTapCancel: () {
        setState(() {
          _isPressed = false; // Reset if tap is canceled
        });
      },
      child: Transform.scale(
        scale: _isPressed ? 0.97 : 1.0, // Scale down when pressed
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150), // Smooth transition
          width: widget.isWeight ? double.infinity : 130.w,
          padding: EdgeInsets.symmetric(vertical: 20.r),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: _isPressed
                ? AppColor.lightWhite.withOpacity(0.9)
                : AppColor.lightWhite.withOpacity(0.6), // Change color on press
            boxShadow: _isPressed
                ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                offset: const Offset(0, 6),
                blurRadius: 10,
                spreadRadius: 2, // Add shadow on press
              ),
            ]
                : [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                offset: const Offset(0, 3),
                blurRadius: 6,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Center(
            child: CustomTextInter(
              text: widget.name,
              size: 16,
              fontWeight: FontWeight.w600,
              color: _isPressed ? Colors.grey.shade200 : Colors.white, // Text color on press
            ),
          ),
        ),
      ),
    );
  }
}
