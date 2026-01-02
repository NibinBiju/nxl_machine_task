import 'package:flutter/material.dart';
import 'package:nxl_machine_task/provider/auth_provider.dart';
import 'package:nxl_machine_task/widgets/auth_button.dart';
import 'package:nxl_machine_task/widgets/auth_fields_widgets.dart';
import 'package:nxl_machine_task/widgets/auth_header_widget.dart';
import 'package:provider/provider.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthServicesProvider>(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: AuthHeaderWidget(headerText: "User Registration")),

            Expanded(
              flex: 3,
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(height: 27),

                        AuthTextField(
                          controller: _nameController,
                          hintText: "Full Name",
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Name is required";
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        AuthTextField(
                          controller: _emailController,
                          hintText: "Email",
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Email is required";
                            }
                            if (!value.contains('@')) {
                              return "Enter a valid email";
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        AuthTextField(
                          controller: _passwordController,
                          hintText: "Password",
                          isPassword: true,
                          validator: (value) {
                            if (value == null || value.length < 6) {
                              return "Password must be at least 6 characters";
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        AuthTextField(
                          controller: _confirmPasswordController,
                          hintText: "Confirm Password",
                          isPassword: true,
                          validator: (value) {
                            if (value != _passwordController.text) {
                              return "Passwords do not match";
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 48),

                        auth.isLoading
                            ? const CircularProgressIndicator()
                            : AuthButton(
                                buttonText: 'Register',
                                formKey: _formKey,
                                emailController: _emailController,
                                passwordController: _passwordController,
                                onTap: () async {
                                  if (_formKey.currentState!.validate()) {
                                    await auth.register(
                                      _emailController.text,
                                      _passwordController.text,
                                    );

                                    if (auth.errorMessage != null) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(auth.errorMessage!),
                                        ),
                                      );
                                    } else {
                                      Navigator.pop(context);
                                    }
                                  }
                                },
                              ),

                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text("Back to Login"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
