import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/util/constants/colors.dart';
import 'package:waiting_staff_mgt/util/constants/image_strings.dart';

class ProfileHeader extends StatefulWidget {
  const ProfileHeader({super.key});

  @override
  State<ProfileHeader> createState() => ProfileHeaderState();
}

class ProfileHeaderState extends State<ProfileHeader> {

  String? userName;
  String? employeeId;
  String? email;

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  void loadUserData() {
    final storage = GetStorage();

    setState(() {
      userName = storage.read('user_name') ?? 'User';
      employeeId = storage.read('employee_id') ?? 'XXXXXX';
      email = storage.read('email') ?? '';
    });
  }


  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // The Profile Image
        CircleAvatar(
          radius: 54, // 108px diameter
          backgroundImage: AssetImage(
            ImageStrings.waitingStaff
          ),
        ),
        SizedBox(width: 20),
        // The Text Content (use Expanded to fill remaining space)
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Name
              Text( // Provide a default value for userName if it's null
                userName ?? 'User Name',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Color.fromRGBO(30, 41, 59, 1),
                ),
              ),
              SizedBox(height: 4),
              // Employee ID
              Text( // Use the loaded employeeId
                'Employee ID: ${employeeId ?? 'XXXXXX'}',
                style: TextStyle(
                  fontSize: 15,
                  color: Color.fromRGBO(100, 116, 139, 1),
                ),
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Iconsax.message,
                    size: 16, 
                    color: AppColors.black
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      email ?? 'N/A', // Use the loaded email
                      style: TextStyle(
                        fontSize: 12,
                        color: Color.fromRGBO(30, 41, 59, 1),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              // Edit Profile Button
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  backgroundColor: Color.fromRGBO(226, 232, 240, 1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                child: Text(
                  'Edit Profile',
                  style: TextStyle(
                    color: Color.fromRGBO(30, 41, 59, 1),
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}