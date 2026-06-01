import 'package:flutter/material.dart';
import 'package:washx/auth_service.dart';
import 'otp_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final AuthService authService = AuthService();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirm = true;
  bool agreeTerms = false;

  String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter email";
    }

    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return "Enter valid email";
    }

    return null;
  }

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter password";
    }

    if (value.length < 6) {
      return "Password must be 6+ characters";
    }

    return null;
  }

  String? confirmPasswordValidator(String? value) {
    if (value != passwordController.text) {
      return "Password does not match";
    }

    return null;
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Create Account",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 6),

                        Text(
                          "Join WASHX today",
                          style: TextStyle(color: Colors.white70, fontSize: 18),
                        ),
                      ],
                    ),

                    Container(
                      height: 52,
                      width: 52,

                      decoration: BoxDecoration(
                        color: const Color(0xFF111111),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white10),
                      ),

                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        icon: const Icon(Icons.close, color: Colors.amber),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 35),

                buildLabel("FULL NAME"),

                buildTextField(
                  controller: nameController,
                  hint: "Enter your name",
                ),

                const SizedBox(height: 20),

                buildLabel("EMAIL"),

                buildTextField(
                  controller: emailController,
                  hint: "Enter your email",
                  validator: emailValidator,
                ),

                const SizedBox(height: 20),

                buildLabel("PHONE NUMBER"),

                buildTextField(
                  controller: phoneController,
                  hint: "Enter your phone number",
                ),

                const SizedBox(height: 20),

                buildLabel("PASSWORD"),

                buildTextField(
                  controller: passwordController,
                  hint: "Enter your password",
                  obscure: obscurePassword,
                  validator: passwordValidator,

                  suffix: IconButton(
                    onPressed: () {
                      setState(() {
                        obscurePassword = !obscurePassword;
                      });
                    },

                    icon: Icon(
                      obscurePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,

                      color: Colors.amber,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                buildLabel("CONFIRM PASSWORD"),

                buildTextField(
                  controller: confirmPasswordController,

                  hint: "Confirm your password",

                  obscure: obscureConfirm,

                  validator: confirmPasswordValidator,

                  suffix: IconButton(
                    onPressed: () {
                      setState(() {
                        obscureConfirm = !obscureConfirm;
                      });
                    },

                    icon: Icon(
                      obscureConfirm
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,

                      color: Colors.amber,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          agreeTerms = !agreeTerms;
                        });
                      },

                      child: Container(
                        height: 22,
                        width: 22,

                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),

                          border: Border.all(color: Colors.amber),

                          color: agreeTerms ? Colors.amber : Colors.transparent,
                        ),

                        child: agreeTerms
                            ? const Icon(
                                Icons.check,
                                size: 16,
                                color: Colors.black,
                              )
                            : null,
                      ),
                    ),

                    const SizedBox(width: 14),

                    const Expanded(
                      child: Text(
                        "I agree to the Terms & Conditions",
                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 62,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),

                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        if (!agreeTerms) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Accept Terms & Conditions"),
                            ),
                          );

                          return;
                        }

                        try {
                          await authService.signInWithOtp(
                            emailController.text.trim(),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("OTP sent to email")),
                          );

                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (_) => OtpScreen(
                                email: emailController.text.trim(),

                                name: nameController.text.trim(),
                              ),
                            ),
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text(e.toString())));
                        }
                      }
                    },

                    child: const Text(
                      "Sign Up",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    const Text(
                      "Already have an account?",
                      style: TextStyle(color: Colors.white60, fontSize: 16),
                    ),

                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      child: const Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.amber,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),

      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 14,
          letterSpacing: 3,
        ),
      ),
    );
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String hint,
    bool obscure = false,
    Widget? suffix,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,

      style: const TextStyle(color: Colors.white),

      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white38),

        suffixIcon: suffix,

        filled: true,
        fillColor: const Color(0xFF0F0F0F),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 20,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.amber),
        ),
      ),
    );
  }
}
