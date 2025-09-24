import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:i_declare/core/apps_icon.dart';
import 'package:i_declare/core/global_widgets/custom_text_inter.dart';
import 'package:url_launcher/url_launcher.dart';

class DonateButton extends StatefulWidget {
  const DonateButton({super.key});

  @override
  _DonateButtonState createState() => _DonateButtonState();
}

class _DonateButtonState extends State<DonateButton> {
  Color _currentColor = const Color(0xff08749c); // Initial color
  final Color _toggleColor = const Color(0xff4CAF50); // Color after click

  // Function to launch URL and change color temporarily
  void _launchURL() async {
    const url = 'https://www.paypal.me/Ideclaredonation?locale.x=it_IT';
    // ignore: deprecated_member_use
    await launch(url);

    // Temporarily change color
    setState(() {
      _currentColor = _toggleColor;
    });

    // Revert color after 1 second
    Timer(Duration(seconds: 1), () {
      setState(() {
        _currentColor = const Color(0xff08749c); // Revert to initial color
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10.r),
      onTap: _launchURL,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300), // Animation duration
        width: 130.w,
        padding: EdgeInsets.symmetric(vertical: 18.r, horizontal: 20.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: _currentColor,
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SvgPicture.asset(
                AppIcon.paypal,
                height: 24.h,
                width: 24.w,
              ),
              CustomTextInter(
                text: 'Donate',
                size: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
