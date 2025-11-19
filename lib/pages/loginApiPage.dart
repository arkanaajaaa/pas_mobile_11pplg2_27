import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/controllers/LoginApiController.dart';
import 'package:pas_mobile_11pplg2_27/widgets/cbutton.dart';
import 'package:pas_mobile_11pplg2_27/widgets/ctexfiled.dart';

class LoginApiPage extends StatelessWidget {
  LoginApiPage({super.key});

  final TextEditingController emailC = TextEditingController();
  final TextEditingController passwordC = TextEditingController();
  final LoginApiController loginC = Get.put(LoginApiController());

  static const Color primaryBlack = Color.fromARGB(255, 0, 0, 0);
  static const Color primaryRed = Color.fromARGB(255, 198, 16, 16);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    "Ark",
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w900,
                      color: primaryRed,
                    ),
                  ),
                  Text(
                    "Stream",
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w900,
                      color: primaryBlack,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 35),

              const Align(
                alignment: Alignment.center,
                child: Text(
                  "Login to your Account",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              
              CustomTextField(
                controller: emailC,
                hint: "Email",
                keyboardType: TextInputType.emailAddress,
              ),

             
              CustomTextField(
                controller: passwordC,
                hint: "Password",
                obscure: true,
              ),

              const SizedBox(height: 20),

             
              Obx(
                () => PrimaryButton(
                  text: "Sign In",
                  isLoading: loginC.isLoading.value,
                  onPressed: () {
                    if (emailC.text.isEmpty || passwordC.text.isEmpty) {
                      Get.snackbar(
                        "Attention",
                        "Please Fill in all fields",
                        backgroundColor: Colors.red,
                        colorText: Colors.white,
                      );
                    } else {
                      loginC.loginWithApi(
                        emailC.text.trim(),
                        passwordC.text.trim(),
                      );
                    }
                  },
                ),
              ),

              const SizedBox(height: 25),

              Text(
                "- Or continue manually -",
                style: TextStyle(color: Colors.grey[600], fontSize: 14),
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: loginC.SignUp,
                child: Text.rich(
                  TextSpan(
                    text: "Don't have an account? ",
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                    children: const [
                      TextSpan(
                        text: "Sign up",
                        style: TextStyle(
                          color: primaryBlack,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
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
