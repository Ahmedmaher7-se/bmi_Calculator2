import 'package:flutter/material.dart';
import 'package:flutter_application_2/core/colors.dart';

class GenderCard extends StatelessWidget {
  const GenderCard({
    super.key,required this.title , required this.icon, required this.color, required this.onTap});
    final String title;
    final  IconData icon;
    final Color color;
    final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
               color: AppColors.whiteColor,
               size: 90,
               ),
               Text(title,
               style: TextStyle(
                color: AppColors.whiteColor,
                fontSize: 18
               ),)
               ],
          ),
        ),
      ),
    );
  }
}
