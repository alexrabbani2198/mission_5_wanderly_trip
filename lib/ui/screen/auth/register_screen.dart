import 'package:flutter/material.dart';
import 'package:wanderly/core/auth/auth_store.dart';
import 'package:wanderly/ui/widget/app_button.dart';
import 'package:wanderly/ui/widget/app_dropdown.dart';
import 'package:wanderly/ui/widget/app_phone_field.dart';
import 'package:wanderly/ui/widget/app_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  String? selectedGender;
  final List<CountryPhone> countries = const [
    CountryPhone(
      name: 'Indonesia',
      dialCode: '+62',
      flagAsset: 'assets/images/flags/id.png',
    ),
    CountryPhone(
      name: 'Singapore',
      dialCode: '+65',
      flagAsset: 'assets/images/flags/sg.png',
    ),
    CountryPhone(
      name: 'United States',
      dialCode: '+1',
      flagAsset: 'assets/images/flags/us.png',
    ),
  ];
  CountryPhone? selectedCountry;
  final TextEditingController phoneController = TextEditingController();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController passwordConfirmController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    selectedCountry = countries.first;
  }

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Image.asset('assets/images/logo.png', width: 300),
                    ),
                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white : Colors.black,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isDark ? Colors.black : Colors.white,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Account Register',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: isDark ? Colors.black : Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 20),

                          AppTextField(
                            label: 'Full Name',
                            hintText: 'Your Full Name',
                            fontColor: isDark ? Colors.black : Colors.white,
                            controller: nameController,
                          ),
                          const SizedBox(height: 20),

                          AppTextField(
                            label: 'Email',
                            hintText: 'your.email@domain.com',
                            fontColor: isDark ? Colors.black : Colors.white,
                            controller: emailController,
                          ),
                          const SizedBox(height: 20),

                          AppDropdown(
                            label: 'Jenis Kelamin',
                            items: const ['Laki-laki', 'Perempuan'],
                            value: selectedGender,
                            isRequired: true,
                            fontColor: isDark ? Colors.black : Colors.white,
                            onChanged: (value) {
                              setState(() {
                                selectedGender = value;
                              });
                            },
                          ),

                          const SizedBox(height: 20),

                          AppPhoneField(
                            label: 'Mobile',
                            hintText: 'Your Mobile Number',
                            countries: countries,
                            selectedCountry: selectedCountry,
                            isRequired: true,
                            fontColor: isDark ? Colors.black : Colors.white,
                            onCountryChanged: (value) {
                              setState(() {
                                selectedCountry = value;
                              });
                            },
                          ),
                          const SizedBox(height: 20),

                          AppTextField(
                            label: 'Password',
                            hintText: 'Your Password',
                            fontColor: isDark ? Colors.black : Colors.white,
                            isRequired: true,
                            isPassword: true,
                            controller: passwordController,
                          ),
                          const SizedBox(height: 20),

                          AppTextField(
                            label: 'Confirm Password',
                            hintText: 'Confirm Your Password',
                            fontColor: isDark ? Colors.black : Colors.white,
                            isRequired: true,
                            isPassword: true,
                            controller: passwordConfirmController,
                          ),
                          const SizedBox(height: 20),

                          Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              'Forgot Password?',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: isDark ? Colors.black : Colors.white,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),

                          AppButton(
                            text: 'Register',
                            onPressed: () {
                              final user = AppUser(
                                fullName: nameController.text.trim(),
                                email: emailController.text.trim(),
                                password: passwordController.text.trim(),
                                gender: selectedGender ?? 'Perempuan',
                                phone: phoneController.text.trim(),
                              );

                              final success = AuthStore.register(user);

                              if (success) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Register berhasil'),
                                  ),
                                );
                                Navigator.pushNamed(context, '/signin');
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Email sudah terdaftar'),
                                  ),
                                );
                              }
                            },
                            backgroundColor: Color.fromRGBO(128, 142, 228, 1),
                            foregroundColor: isDark
                                ? Colors.black
                                : Colors.white,
                          ),
                          const SizedBox(height: 20),
                          AppButton(
                            text: 'Login',
                            onPressed: () {},
                            backgroundColor: Color.fromRGBO(226, 252, 217, 0.8),
                            foregroundColor: Color.fromRGBO(128, 142, 228, 1),
                          ),
                          const SizedBox(height: 20),

                          Row(
                            children: [
                              const Expanded(
                                child: Divider(
                                  color: Color.fromRGBO(230, 230, 230, 1),
                                ),
                              ),
                              Text(
                                ' or ',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: const Color.fromRGBO(230, 230, 230, 1),
                                ),
                              ),
                              const Expanded(
                                child: Divider(
                                  color: Color.fromRGBO(230, 230, 230, 1),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          AppButton(
                            text: 'Masuk dengan Google',
                            backgroundColor: const Color.fromRGBO(
                              238,
                              238,
                              238,
                              1,
                            ),
                            foregroundColor: Colors.black,
                            icon: Image.asset(
                              'assets/images/google.png',
                              width: 28,
                            ),
                            onPressed: () {},
                          ),
                          const SizedBox(height: 20),

                          AppButton(
                            text: 'Masuk dengan Apple',
                            backgroundColor: const Color.fromRGBO(
                              238,
                              238,
                              238,
                              1,
                            ),
                            foregroundColor: Colors.black,
                            icon: isDark
                                ? Image.asset(
                                    'assets/images/apple_white.png',
                                    width: 28,
                                  )
                                : Image.asset(
                                    'assets/images/apple_black.png',
                                    width: 28,
                                  ),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'By clicking continue, you agree to our ',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: const Color.fromRGBO(130, 130, 130, 1),
                            ),
                          ),
                          TextSpan(
                            text: 'Terms of Service ',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                          TextSpan(
                            text: 'and ',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: const Color.fromRGBO(130, 130, 130, 1),
                            ),
                          ),
                          TextSpan(
                            text: 'Privacy Policy.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: isDark ? Colors.white : Colors.black,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
