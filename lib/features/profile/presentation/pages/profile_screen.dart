import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mening profilim'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            Center(
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 100.w,
                        height: 100.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10)),
                          ],
                          image: const DecorationImage(
                            image: NetworkImage('https://www.figma.com/api/mcp/asset/3b657488-4989-4259-9065-7dbab0a03e9a'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          padding: EdgeInsets.all(8.w),
                          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                          child: Icon(Icons.camera_alt_rounded, color: Colors.white, size: 16.w),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Abror Mahmudov',
                    style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '+998 90 123 45 67',
                    style: TextStyle(fontSize: 14.sp, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.h),
            _ProfileTile(icon: Icons.person_outline_rounded, title: 'Shaxsiy ma\'lumotlar'),
            _ProfileTile(icon: Icons.security_rounded, title: 'Xavfsizlik'),
            _ProfileTile(icon: Icons.language_rounded, title: 'Tilni o\'zgartirish', trailing: 'O\'zbekcha'),
            _ProfileTile(icon: Icons.help_outline_rounded, title: 'Yordam markazi'),
            SizedBox(height: 32.h),
            ListTile(
              onTap: () {
                context.read<AuthBloc>().add(LogoutRequested());
                context.go('/');
              },
              leading: Container(
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(color: AppColors.error.withOpacity(0.1), shape: BoxShape.circle),
                child: Icon(Icons.logout_rounded, color: AppColors.error, size: 20.w),
              ),
              title: Text('Chiqish', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.error)),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? trailing;

  const _ProfileTile({required this.icon, required this.title, this.trailing});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(vertical: 4.h),
      leading: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(color: const Color(0xFFF3F4F6), shape: BoxShape.circle),
        child: Icon(icon, color: AppColors.textIconDark, size: 20.w),
      ),
      title: Text(title, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailing != null) ...[
            Text(trailing!, style: TextStyle(color: AppColors.textSecondary, fontSize: 14.sp)),
            SizedBox(width: 8.w),
          ],
          Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary),
        ],
      ),
    );
  }
}
