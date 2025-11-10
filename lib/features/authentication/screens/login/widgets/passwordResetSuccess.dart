import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:waiting_staff_mgt/features/authentication/screens/login/login_screen.dart';
import 'package:waiting_staff_mgt/util/constants/colors.dart';

class PasswordResetSuccess extends StatelessWidget {
  const PasswordResetSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: BoxConstraints(maxWidth: 440),
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                SizedBox(height: 100),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        'Set New Password',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color.fromRGBO(15, 23, 42, 1),
                          fontSize: 28.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Create a new, secure password for your account.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color.fromRGBO(100, 116, 139, 1),
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24.0),
                    ],
                  ),
                ),

                buildPasswordStrengthIndicator(),
                const SizedBox(height: 20.0),

                buildPasswordField(label: 'New Password', hint: 'Enter new password'),
                const SizedBox(height: 16.0),

                // --- Confirm Password Field ---
                buildPasswordField(label: 'Confirm New Password', hint: 'Confirm your new password'),
                const SizedBox(height: 24.0),

                // --- Password Requirements Checklist ---
                buildPasswordRequirements(),
                const SizedBox(height: 32.0),

                // --- Set Password Button ---
                ElevatedButton(
                  onPressed: () {
                    // TODO: Implement password setting logic
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromRGBO(19, 109, 236, 1), // Blue color
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Set Password',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),

                // --- Return to Login ---
                TextButton(
                  onPressed: () {
                    Get.to(()=> LoginScreen());
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Iconsax.arrow_left,
                        color: Color.fromRGBO(19, 109, 236, 1), // Blue color
                        size: 24.0,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Return to Login',
                        style: TextStyle(
                          color: Color.fromRGBO(19, 109, 236, 1), // Blue color
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildPasswordField({required String label, required String hint}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 4.0),
          child: Text(
            label,
            style: TextStyle(
              color: Color.fromRGBO(51, 65, 85, 1),
              fontSize: 14,
              fontWeight: FontWeight.normal,
            ),
          ),
        ),
        TextFormField(
          obscureText: true,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: Color.fromRGBO(15, 23, 42, 1),
            ),
            filled: true,
            fillColor: Color.fromRGBO(246, 247, 248, 1),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Color.fromRGBO(203, 213, 225, 1),
                width: 1,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Color.fromRGBO(203, 213, 225, 1),
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Color.fromRGBO(19, 109, 236, 1), // Example focus color
                width: 2,
              ),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 14.0),
            suffixIcon: IconButton(
              icon: Icon(Iconsax.eye_slash, color: Color.fromRGBO(15, 23, 42, 1)), // Replaced SVG with Icon
              onPressed: () {
                // TODO: Toggle password visibility
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget buildPasswordStrengthIndicator() {
    // This is a simplified representation of the "Medium" strength indicator.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              'Medium', // The text is aligned left
              style: TextStyle(
                color: Color.fromRGBO(255, 193, 7, 1), // Orange/Yellow color for medium
                fontSize: 14,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8.0),
        Row(
          children: <Widget>[
            buildStrengthBar(Color.fromRGBO(239, 68, 68, 1)), // Red (Weak/Part 1)
            const SizedBox(width: 4.0),
            buildStrengthBar(Color.fromRGBO(255, 193, 7, 1)), // Yellow (Medium/Part 2)
            const SizedBox(width: 4.0),
            buildStrengthBar(Color.fromRGBO(226, 232, 240, 1)), // Grey (Unfilled/Part 3)
            const SizedBox(width: 4.0),
            buildStrengthBar(Color.fromRGBO(226, 232, 240, 1)), // Grey (Unfilled/Part 4)
          ],
        ),
      ],
    );
  }

  Widget buildStrengthBar(Color color) {
    return Expanded(
      child: Container(
        height: 6,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9999),
          color: color,
        ),
      ),
    );
  }

  Widget buildPasswordRequirements() {
    final List<String> requirements = [
      'At least 8 characters',
      'One uppercase letter',
      'One number',
      'One special character (!@#\$%)',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: requirements.map((text) => buildRequirementItem(text)).toList(),
    );
  }

  Widget buildRequirementItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: <Widget>[
          Icon(
            Icons.check_circle_outline, // Placeholder for the checkmark/status icon
            size: 16.0,
            color: Color.fromRGBO(71, 85, 105, 1), // Text color for consistency
          ),
          const SizedBox(width: 12.0),
          Text(
            text,
            style: TextStyle(
              color: Color.fromRGBO(71, 85, 105, 1),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}