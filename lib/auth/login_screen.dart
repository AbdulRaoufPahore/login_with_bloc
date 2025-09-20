import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_bloc_state_management/bloc/auth_bloc.dart';
import 'package:login_bloc_state_management/bloc/auth_event.dart';
import 'package:login_bloc_state_management/bloc/auth_state.dart';
import 'package:login_bloc_state_management/screens/home_screen.dart';
import 'package:velocity_x/velocity_x.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isVisible = false;

  @override
  void dispose() {
    // TODO: implement dispose
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    context.read<AuthBloc>().add(LoginSubmitted());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthFail) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          } else if (state is AuthSuccess) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 120),

          child: Center(
            child: Form(
              key: formKey,
              child:
                  Column(
                        // mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,

                        children: [
                          15.heightBox,
                          "Login".text
                              .letterSpacing(4)
                              .size(20)
                              .uppercase
                              .bold
                              .make(),
                          30.heightBox,
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            onChanged: (value) {
                              context.read<AuthBloc>().add(EmailChanged(value));
                            },
                            validator: (value) =>
                                (value == null || value.isEmpty)
                                ? "Enter Email"
                                : null,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: Colors.white),
                              ),
                              hintText: "Email",
                              prefixIcon: Icon(Icons.email, size: 20),
                            ),
                          ),
                          20.heightBox,
                          TextFormField(
                            controller: _passwordController,
                            obscureText: isVisible,
                            onChanged: (value) {
                              context.read<AuthBloc>().add(
                                PasswordChanged(value),
                              );
                            },
                            validator: (value) =>
                                (value == null || value.isEmpty)
                                ? 'Enter Password'
                                : null,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: Colors.white),
                              ),
                              prefixIcon: Icon(Icons.lock, size: 20),
                              hintText: "Password",
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    isVisible = !isVisible;
                                  });
                                },
                                icon: isVisible
                                    ? Icon(Icons.visibility, size: 20)
                                    : Icon(Icons.visibility_off, size: 20),
                              ),
                            ),
                          ),
                          20.heightBox,

                          BlocBuilder<AuthBloc, AuthState>(
                                builder: (context, state) {
                                  final isLoading = state is AuthLoading;
                                  return ElevatedButton(
                                    onPressed: isLoading
                                        ? null
                                        : () {
                                            if (formKey.currentState!
                                                .validate()) {
                                              _submit();
                                            }
                                          },
                                    child: isLoading
                                        ? CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                  Colors.white,
                                                ),
                                          )
                                        : "Login".text.make(),
                                  );
                                },
                              ).box
                              .width(double.infinity)
                              .height(50)
                              .border(
                                style: BorderStyle.solid,
                                color: Colors.blue,
                              )
                              .roundedSM
                              .shadowSm
                              .make(),
                          10.heightBox,
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {},

                              child: "Forget Password?".text.semiBold.white
                                  .make(),
                            ),
                          ),
                          20.heightBox,
                          ElevatedButton(
                                onPressed: () {},
                                child: "Signup".text.make(),
                              ).box
                              .width(double.infinity)
                              .height(50)
                              .border(
                                style: BorderStyle.solid,
                                color: Colors.blue,
                              )
                              .roundedSM
                              .shadowSm
                              .make(),
                          20.heightBox,
                        ],
                      ).box.roundedSM
                      .padding(EdgeInsetsGeometry.all(30))
                      .border(color: Colors.white, width: 0.6)
                      .outerShadowSm
                      .make(),
            ),
          ).box.make(),
        ),
      ),
    );
  }
}
