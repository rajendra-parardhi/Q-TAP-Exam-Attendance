import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:qtap_attandance/core/constants/app_colors.dart';

void showManualEntryDialog(
    BuildContext context,
    Function(String) onSubmit,
    ) {
  final controller = TextEditingController();

  final formKey = GlobalKey<FormState>();

  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [

                  const SizedBox(width: 24), // keep your left spacing

                  // 🔹 Flexible Title (Prevents Overflow)
                  Expanded(
                    child: const Text(
                      "Manual Attendance Entry",
                      style: TextStyle(
                        color: AppColors.primaryMaroon,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ),

                  // 🔹 Close Button
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.close,
                      color: Colors.blueGrey,
                      size: 24,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),
              const Text(
                "Enter the Student ID Number to mark attendance:",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.blueGrey, fontSize: 14),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: controller,
                decoration: InputDecoration(
                  prefixIcon: const Icon(
                    Icons.badge_outlined,
                    color: Colors.blueGrey,
                  ),
                  hintText: "Enter ID Number",
                  filled: true,
                  fillColor: const Color(0xFFF9F9F9),
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.grey, width: 0.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.primaryMaroon),
                  ),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter Student ID";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text("Attendance Mode: Manual",
                    style: TextStyle(color: Colors.blueGrey, fontSize: 12)),
              ),
              const SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        side: const BorderSide(color: Colors.grey),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius
                            .circular(10)),
                      ),
                      child: const Text(
                          "Cancel", style: TextStyle(color: Colors.blueGrey)),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          Navigator.pop(context);
                          onSubmit(controller.text.trim().toUpperCase());
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryMaroon,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius
                            .circular(10)),
                      ),
                      child: const Text("Verify Student",
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        )
      );
    },
  );
}
