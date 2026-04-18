import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../bloc/auth_bloc.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _agreeToTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.pop(),
        ),
        title: const Text("Ro'yxatdan o'tish"),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            context.go('/home');
          } else if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 32.h),
                  Text(
                    'Hisob yaratish',
                    style: TextStyle(
                      fontSize: 36.sp,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF0F172A),
                      letterSpacing: -0.9,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Davom etish uchun ma’lumotlaringizni kiriting\nva bank xizmatlaridan foydalaning.',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: const Color(0xFF64748B),
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: 32.h),
                  AppTextField(
                    label: 'To‘liq ism',
                    hintText: 'Ism va familiyangizni kiriting',
                    controller: _nameController,
                    prefixIcon: Icon(Icons.person_outline_rounded, color: const Color(0xFF94A3B8), size: 20.h),
                  ),
                  SizedBox(height: 20.h),
                  AppTextField(
                    label: 'Telefon raqami',
                    hintText: '(_ _) _ _ _  _ _  _ _',
                    controller: _phoneController,
                    prefixText: '+998',
                    keyboardType: TextInputType.phone,
                    prefixIcon: Icon(Icons.phone_outlined, color: const Color(0xFF94A3B8), size: 20.h),
                  ),
                  SizedBox(height: 20.h),
                  AppTextField(
                    label: 'Parol yaratish',
                    hintText: 'Kamida 8 ta belgi',
                    controller: _passwordController,
                    isPassword: _obscurePassword,
                    prefixIcon: Icon(Icons.lock_outline_rounded, color: const Color(0xFF94A3B8), size: 20.h),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                        color: const Color(0xFF94A3B8),
                        size: 20.h,
                      ),
                      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 24.w,
                        height: 24.w,
                        child: Checkbox(
                          value: _agreeToTerms,
                          onChanged: (value) => setState(() => _agreeToTerms = value ?? false),
                          activeColor: const Color(0xFFEC5B13),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _agreeToTerms = !_agreeToTerms),
                          child: Text.rich(
                            TextSpan(
                              text: 'Men ',
                              children: [
                                TextSpan(
                                  text: 'Foydalanish shartlari',
                                  style: TextStyle(color: const Color(0xFFEC5B13), fontWeight: FontWeight.w600),
                                ),
                                const TextSpan(text: ' va maxfiylik siyosatiga roziman.'),
                              ],
                            ),
                            style: TextStyle(color: const Color(0xFF475569), fontSize: 13.sp),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  AppButton(
                    text: 'Ro‘yxatdan o‘tish',
                    isLoading: state is AuthLoading,
                    onPressed: _agreeToTerms
                        ? () {
                            context.read<AuthBloc>().add(
                                  RegisterRequested(
                                    _nameController.text,
                                    _phoneController.text,
                                    _passwordController.text,
                                  ),
                                );
                          }
                        : () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Iltimos, shartlarga rozi bo\'ling')),
                            );
                          },
                  ),
                  SizedBox(height: 32.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Profilingiz bormi? ",
                        style: TextStyle(
                          color: const Color(0xFF64748B),
                          fontSize: 16.sp,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => context.pop(),
                        child: Text(
                          "Tizimga kirish",
                          style: TextStyle(
                            color: const Color(0xFFEC5B13),
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 32.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
