import 'package:flutter/material.dart';
import 'package:flutter_application_2/Widgets/gender_card.dart';
import 'package:flutter_application_2/Widgets/main_button.dart';
import 'package:flutter_application_2/Widgets/weight_age_card.dart';
import 'package:flutter_application_2/core/colors.dart';
import 'package:flutter_application_2/page/result_screen.dart';


class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  int weight = 70;
  int age = 24;
  int height = 170;
  bool isMale = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        title: const Text("Bmi Calculator"),
        centerTitle: true,
        backgroundColor: AppColors.bgColor,
        titleTextStyle: TextStyle(color: Color(0xFFFFFFFF)),
      ),
      body: Column(
        spacing: 10,
        children: [
          // male and female
          maleAndFemale(),

          //height
          heightUI(),

          // weight and age
          weightAndAge(),

          //button
          MainButton(
  onTap: () {
    double bmi = weight / ((height / 100) * (height / 100));

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(bmi: bmi),
      ),
    );
  },
),
        ],
      ),
    );
  }

  Expanded heightUI() {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.secondaryColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Text('Height', style: TextStyle(color: AppColors.whiteColor)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  height.toString(),
                  style: TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('cm', style: TextStyle(color: AppColors.whiteColor)),
              ],
            ),
            Slider(
              value: height.toDouble(),
              onChanged: (value) {
                setState(() {
                  height = value.toInt();
                });
              },
              min: 80,
              max: 220,
              activeColor: AppColors.primaryColor,
              inactiveColor: AppColors.greyColor,
            ),
          ],
        ),
      ),
    );
  }

  Expanded maleAndFemale() {

    return Expanded(
      child: Row(
        spacing: 10,
        children: [
          GenderCard(
            title: 'Male',
            icon: Icons.male,
            color: isMale ? AppColors.primaryColor : AppColors.secondaryColor,
            onTap: () {
              setState(() {
                isMale = true;
              });
            },
          ),
          GenderCard(
            title: 'Female',
            icon: Icons.female,
            color: !isMale ? AppColors.primaryColor : AppColors.secondaryColor,
            onTap: () {
              setState(() {
                isMale = false;
              });
            },
          ),
        ],
      ),
    );
  }

  Expanded weightAndAge() {
    return Expanded(
      child: Row(
        spacing: 10,
        children: [
          WeightAgeCard(
            title: 'Weight',
            value: weight,
            onAdd: () {
              setState(() {
                weight++;
              });
            },
            onRemove: () {
              if (weight > 30) {
                setState(() {
                  weight--;
                });
              }
            },
          ),
          WeightAgeCard(
            title: 'age',
            value: age,
            onAdd: () {
              setState(() {
                age++;
              });
            },
            onRemove: () {
              if (age > 1) {
                setState(() {
                  age--;
                });
              }
            },
          ),
        ],
      ),
    );
  }
}
