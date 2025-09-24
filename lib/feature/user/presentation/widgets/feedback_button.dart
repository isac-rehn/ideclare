import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class FeedbackButton extends StatefulWidget {
  const FeedbackButton({super.key});

  @override
  _FeedbackButtonState createState() => _FeedbackButtonState();
}

class _FeedbackButtonState extends State<FeedbackButton> {
  bool _isPrimaryColor = true;
  bool _isRotated = false;

  // Function to launch Google URL
  void _launchUrl() async {
    final Uri url = Uri.parse('https://forms.gle/tzV9D7d19X6CvZ177');
    await launchUrl(url);

    // Toggle color and rotation after launch
    setState(() {
      _isPrimaryColor = !_isPrimaryColor;
      _isRotated = !_isRotated;
    });

    // Revert color and rotation after 1 second
    Timer(Duration(seconds: 1), () {
      setState(() {
        _isPrimaryColor = !_isPrimaryColor;
        _isRotated = !_isRotated;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10.r),
      onTap: _launchUrl,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        width: 130.w,
        padding: EdgeInsets.symmetric(vertical: 18.r, horizontal: 12.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: _isPrimaryColor ? const Color(0xff08749c) : const Color(0xff4CAF50),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AnimatedRotation(
                turns: _isRotated ? 1 : 0, // Full rotation on each tap
                duration: Duration(milliseconds: 300),
                child: Icon(
                  Icons.language, // Globe icon for Google
                  size: 24.h,
                  color: Colors.white,
                ),
              ),
              Text(
                'Feedback',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
