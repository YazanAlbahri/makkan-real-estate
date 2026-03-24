import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../notifier/auth_notifier.dart';
import '../providers/user_provider.dart';

class ProfilePage extends ConsumerStatefulWidget {
  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  void loadProfile() async {
    final token = ref.read(authNotifierProvider).token;

    final user = await ApiUserService().getProfile(token!);

    setState(() {
      nameController.text = user.name ?? "";
      emailController.text = user.email ?? "";
    });
  }

  @override
  Widget build(BuildContext context) {
    final token = ref.watch(authNotifierProvider).token;

    return Scaffold(
      backgroundColor: const Color(0xfffdfdfe),
      appBar: AppBar(
        title: Text("My Profile"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 🔥 Avatar + Name
              Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.grey.shade300,
                      child: Icon(Icons.person, size: 50, color: Colors.white),
                    ),
                    SizedBox(height: 10),
                    Text(
                      nameController.text.isEmpty
                          ? "User"
                          : nameController.text,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30),

              /// 🔹 Name
              Text(
                "Name",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 8),
              _textFieldBuilder(
                controller: nameController,
                hint: "Enter your email",
              ),

              SizedBox(height: 20),

              /// 🔹 Email
              Text(
                "Email",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 8),
              _textFieldBuilder(
                controller: emailController,
                hint: "Enter your email",
              ),
              SizedBox(height: 40),

              Text(
                "Change Password",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 20),

              /// Current Password
              Text(
                "Current Password",
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
              ),
              SizedBox(height: 8),
              _textFieldBuilder(
                controller: currentPasswordController,
                hint: "Enter your current password",
              ),

              SizedBox(height: 15),

              /// New Password
              Text(
                "New Password",
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
              ),
              SizedBox(height: 8),
              _textFieldBuilder(
                controller: newPasswordController,
                hint: "Enter your new password",
              ),

              SizedBox(height: 15),

              /// Confirm Password
              Text(
                "Confirm Password",
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
              ),
              SizedBox(height: 8),
              _textFieldBuilder(
                controller: confirmPasswordController,
                hint: "Confirm new password",
              ),

              SizedBox(height: 30),


              /// 🔥 Save Button
              SizedBox(
                width: double.infinity,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: isLoading
                        ? null
                        : () async {
                      setState(() => isLoading = true);

                      try {
                        /// ✅ تحديث البيانات
                        await ApiUserService().updateProfile(
                          token!,
                          nameController.text,
                          emailController.text,
                        );

                        /// ✅ تغيير كلمة المرور (فقط إذا المستخدم عبّى الحقول)
                        if (currentPasswordController.text.isNotEmpty ||
                            newPasswordController.text.isNotEmpty ||
                            confirmPasswordController.text.isNotEmpty) {

                          /// ✅ تحقق من إدخال الباسورد الحالي
                          if (currentPasswordController.text.isEmpty) {
                            throw Exception("Enter current password ❗");
                          }

                          /// ✅ تحقق من تطابق الباسورد الجديد
                          if (newPasswordController.text != confirmPasswordController.text) {
                            throw Exception("Passwords do not match ❌");
                          }

                          await ApiUserService().changePassword(
                            token,
                            currentPasswordController.text,
                            newPasswordController.text,
                            confirmPasswordController.text,
                          );

                          /// تنظيف الحقول
                          currentPasswordController.clear();
                          newPasswordController.clear();
                          confirmPasswordController.clear();
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Profile updated successfully ✅")),
                        );

                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(e.toString())),
                        );
                      }

                      setState(() => isLoading = false);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff12596b),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: isLoading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                      "Save Changes",
                      style: TextStyle(fontSize: 18,color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _textFieldBuilder({
  required TextEditingController controller,
  required String hint,
  bool obscureText = false,
}) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 6,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    ),
  );
}