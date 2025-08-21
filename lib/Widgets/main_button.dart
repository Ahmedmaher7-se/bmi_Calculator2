import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/colors.dart';

class MainButton extends StatelessWidget {
  const MainButton({
    super.key, required this.onTap,
  });
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
    
        onPressed: onTap,
        child: Text(
          'Calculate',
          style: TextStyle(
            color: AppColors.whiteColor,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
