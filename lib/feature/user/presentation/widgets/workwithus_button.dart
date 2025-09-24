import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class WorkWithUsButton extends StatefulWidget {
  const WorkWithUsButton({super.key});

  @override
  _WorkWithUsButtonState createState() => _WorkWithUsButtonState();
}

class _WorkWithUsButtonState extends State<WorkWithUsButton> {
  bool _isPrimaryColor = true;
  bool _isRotated = false;

  // Function to launch Work With Us URL
  void _launchWorkWithUs() async {
    const url = 'https://forms.gle/1FBmxXRv4hZQP1no6'; // Replace with actual URL
    // ignore: deprecated_member_use
    await launch(url);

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
      onTap: _launchWorkWithUs,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        width: 170.w,
        padding: EdgeInsets.symmetric(vertical: 18.r, horizontal: 20.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: _isPrimaryColor ? Color(0xff08749c) : Color(0xff5a92bc),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AnimatedRotation(
                turns: _isRotated ? 1 : 0, // Full rotation on each tap
                duration: Duration(milliseconds: 300),
                child: Icon(
                  Icons.group, // Different icon for "Work With Us"
                  size: 24.h,
                  color: Colors.white,
                ),
              ),
              Text(
                'Work With Us',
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
