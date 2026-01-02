import 'package:flutter/material.dart';
import 'package:nxl_machine_task/provider/auth_provider.dart';
import 'package:nxl_machine_task/widgets/auth_button.dart';
import 'package:nxl_machine_task/widgets/auth_fields_widgets.dart';
import 'package:nxl_machine_task/widgets/auth_header_widget.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthServicesProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            //header
            Expanded(child: AuthHeaderWidget(headerText: "User Login")),
            //body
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
                        const SizedBox(height: 64),

                        auth.isLoading
                            ? const CircularProgressIndicator()
                            : AuthButton(
                                buttonText: 'Login',
                                formKey: _formKey,
                                emailController: _emailController,
                                passwordController: _passwordController,
                                onTap: () async {
                                  if (!_formKey.currentState!.validate()) {
                                    return;
                                  }

                                  await auth.login(
                                    _emailController.text.trim(),
                                    _passwordController.text.trim(),
                                  );

                                  if (!context.mounted) return;

                                  if (auth.errorMessage != null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(auth.errorMessage!),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Logged in successfully'),
                                        backgroundColor: Colors.green,
                                      ),
                                    );

                                    Navigator.pushReplacementNamed(
                                      context,
                                      '/home',
                                    );
                                  }
                                },
                              ),

                        TextButton(
                          onPressed: () {},
                          child: const Text("Forgot Password?"),
                        ),

                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/register');
                          },
                          child: const Text("Register"),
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
