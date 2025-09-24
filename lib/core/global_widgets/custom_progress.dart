import 'dart:ui'; // Add this line

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../feature/user/controller/category_controller.dart';

class ProgressDialog extends StatelessWidget {
  final RxInt generatedImageCount;
  final VoidCallback onCancel;

  ProgressDialog({required this.generatedImageCount, required this.onCancel});

  @override
  Widget build(BuildContext context) {
    final categoryController = Get.find<GridViewCategoryController>();

    var selectedCategory = categoryController.generatedList.firstWhere(
          (entry) => entry['tittle'] == categoryController.selectedCategory.value,
      orElse: () => {},
    );

    int totalImagesToGenerate = selectedCategory.isNotEmpty ? selectedCategory['number'] : 0;

    return Dialog(
      backgroundColor: Colors.transparent, // Make the dialog background transparent
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.0), // Adjust the border radius as needed
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0), // Adjust the blur intensity
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15), // Semi-transparent background color
              borderRadius: BorderRadius.circular(16.0),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1.0,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 13),
                  SizedBox(
                    width: 24.0,  // Set the desired width
                    height: 24.0, // Set the desired height
                    child: CircularProgressIndicator(
                      strokeWidth: 2.0, // Adjust the thickness of the line
                      color: Colors.blue,
                    ),
                  ),
                  SizedBox(height: 13),
                  Obx(() {
                    return Text(
                      'Generating Image ${generatedImageCount.value}/$totalImagesToGenerate',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Typo_Round_Bold_Demo',
                        color: Colors.white, // Adjust text color for visibility
                      ),
                    );
                  }),
                  SizedBox(height: 8),
                  Obx(() {
                    return Text(
                      'Category: ${categoryController.selectedCategory.value}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.white, // Adjust text color for visibility
                      ),
                    );
                  }),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      Get.back();
                      onCancel();
                    },
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.red,
                    ),
                    child: Text("Cancel"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
