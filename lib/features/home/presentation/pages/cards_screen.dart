import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mening kartalarim'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            onPressed: () => context.push('/cards/add'),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(24.w),
        children: [
          const _CreditCard(
            balance: '12 450 000 UZS',
            number: '4582',
            expiry: '12/26',
            holder: 'ABROR M.',
            gradient: AppColors.purpleGradient,
          ),
          SizedBox(height: 20.h),
          const _CreditCard(
            balance: '3 200 000 UZS',
            number: '9912',
            expiry: '05/27',
            holder: 'ABROR M.',
            gradient: AppColors.orangeGradient,
          ),
          SizedBox(height: 32.h),
          Text(
            'Karta sozlamalari',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16.h),
          _SettingsTile(icon: Icons.lock_outline_rounded, title: 'Kartani bloklash', color: AppColors.error),
          _SettingsTile(icon: Icons.notifications_none_rounded, title: 'SMS xabarnoma', color: AppColors.primary),
          _SettingsTile(icon: Icons.password_rounded, title: 'PIN-kodni o\'zgartirish', color: AppColors.textIconDark),
        ],
      ),
    );
  }
}

class _CreditCard extends StatelessWidget {
  final String balance;
  final String number;
  final String expiry;
  final String holder;
  final LinearGradient gradient;

  const _CreditCard({
    required this.balance,
    required this.number,
    required this.expiry,
    required this.holder,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: 180.h),
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    balance,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Icon(Icons.contactless_outlined, color: Colors.white, size: 24.w),
            ],
          ),
          SizedBox(height: 24.h),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '•••• •••• •••• $number',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18.sp,
                letterSpacing: 2,
              ),
            ),
          ),
          SizedBox(height: 24.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'CARD HOLDER',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 10.sp,
                      ),
                    ),
                    Text(
                      holder,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'EXPIRES',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 10.sp,
                      ),
                    ),
                    Text(
                      expiry,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const _SettingsTile({required this.icon, required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
        child: Icon(icon, color: color, size: 20.w),
      ),
      title: Text(title, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500)),
      trailing: Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary),
    );
  }
}
