import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../app_colors.dart';
import '../home_screen.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {

  final _formKey =
      GlobalKey<FormState>();

  final _nameCtrl =
      TextEditingController();

  final _emailCtrl =
      TextEditingController();

  final _phoneCtrl =
      TextEditingController();

  final _passwordCtrl =
      TextEditingController();

  bool _obscure = true;
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _register() async {

    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    try {

      setState(() {
        _loading = true;
      });

      final credential =
          await FirebaseAuth.instance
              .createUserWithEmailAndPassword(
        email:
            _emailCtrl.text.trim(),
        password:
            _passwordCtrl.text.trim(),
      );

      await credential.user!
          .updateDisplayName(
        _nameCtrl.text.trim(),
      );

      await FirebaseFirestore.instance
          .collection("users")
          .doc(
            credential.user!.uid,
          )
          .set({
        "uid":
            credential.user!.uid,
        "name":
            _nameCtrl.text.trim(),
        "email":
            _emailCtrl.text.trim(),
        "phone":
            _phoneCtrl.text.trim(),
        "createdAt":
            Timestamp.now(),
      });

      await FirebaseAuth.instance
          .currentUser
          ?.reload();

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const HomeScreen(),
        ),
      );

    } on FirebaseAuthException catch (e) {

      String message =
          "Registration failed";

      if (e.code ==
          "email-already-in-use") {
        message =
            "Email already in use";
      } else if (e.code ==
          "weak-password") {
        message =
            "Password is too weak";
      } else if (e.code ==
          "invalid-email") {
        message =
            "Invalid email";
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );

    } catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );

    } finally {

      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType =
        TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(
          icon,
          color:
              AppColors.textSecondary,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          AppColors.background,

      appBar: AppBar(
        title:
            const Text("Create Account"),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 28,
          ),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                const SizedBox(
                    height: 20),

                const Text(
                  "Join Memora",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight:
                        FontWeight.bold,
                    color:
                        AppColors.textPrimary,
                  ),
                ),

                const SizedBox(
                    height: 8),

                const Text(
                  "Start capturing your memories",
                  style: TextStyle(
                    color:
                        AppColors.textSecondary,
                  ),
                ),

                const SizedBox(
                    height: 30),

                _buildField(
                  controller:
                      _nameCtrl,
                  label:
                      "Full Name",
                  icon:
                      Icons.person_outline,
                  validator: (v) {
                    if (v == null ||
                        v.trim().isEmpty) {
                      return "Enter your name";
                    }
                    return null;
                  },
                ),

                const SizedBox(
                    height: 14),

                _buildField(
                  controller:
                      _emailCtrl,
                  label:
                      "Email Address",
                  icon:
                      Icons.mail_outline,
                  keyboardType:
                      TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null ||
                        !v.contains("@")) {
                      return "Enter valid email";
                    }
                    return null;
                  },
                ),

                const SizedBox(
                    height: 14),

                _buildField(
                  controller:
                      _phoneCtrl,
                  label:
                      "Mobile Number",
                  icon:
                      Icons.phone_outlined,
                  keyboardType:
                      TextInputType.phone,
                  validator: (v) {
                    if (v == null ||
                        v.length < 10) {
                      return "Enter valid number";
                    }
                    return null;
                  },
                ),

                const SizedBox(
                    height: 14),

                TextFormField(
                  controller:
                      _passwordCtrl,

                  obscureText:
                      _obscure,

                  validator: (v) {
                    if (v == null ||
                        v.length < 6) {
                      return "Minimum 6 characters";
                    }
                    return null;
                  },

                  decoration:
                      InputDecoration(
                    labelText:
                        "Password",

                    prefixIcon:
                        const Icon(
                      Icons.lock_outline,
                    ),

                    suffixIcon:
                        IconButton(
                      icon: Icon(
                        _obscure
                            ? Icons
                                .visibility_off
                            : Icons
                                .visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscure =
                              !_obscure;
                        });
                      },
                    ),
                  ),
                ),

                const SizedBox(
                    height: 30),

                SizedBox(
                  width:
                      double.infinity,
                  height: 52,

                  child:
                      ElevatedButton(
                    onPressed:
                        _loading
                            ? null
                            : _register,

                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          AppColors
                              .primary,
                    ),

                    child: _loading
                        ? const CircularProgressIndicator(
                            color:
                                Colors.white,
                          )
                        : const Text(
                            "Create Account",
                          ),
                  ),
                ),

                const SizedBox(
                    height: 25),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center,

                  children: [

                    const Text(
                      "Already have an account? ",
                    ),

                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const LoginScreen(),
                          ),
                        );
                      },

                      child: const Text(
                        "Sign In",
                        style: TextStyle(
                          color:
                              AppColors.primary,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                    height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}