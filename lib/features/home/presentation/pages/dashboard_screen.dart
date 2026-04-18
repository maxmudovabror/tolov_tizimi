import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/balance_card.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/promo_card.dart';
import '../widgets/quick_actions_grid.dart';
import '../widgets/recent_transactions.dart';
import '../../../../core/theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const DashboardHeader(userName: 'Abror'),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  SizedBox(height: 16.h),
                  const BalanceCard(
                    balance: '12 450 000 UZS',
                    cardNumber: '4582',
                  ),
                  SizedBox(height: 24.h),
                  const QuickActionsGrid(),
                  SizedBox(height: 24.h),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    clipBehavior: Clip.none,
                    child: Row(
                      children: [
                        const PromoCard(
                          title: 'Omonat ochish',
                          subtitle: 'Yillik 23% gacha daromad oling',
                          buttonText: 'Boshlash',
                          gradient: AppColors.purpleGradient,
                          icon: Icons.savings_rounded,
                          buttonTextColor: Color(0xFF4F46E5),
                        ),
                        SizedBox(width: 16.w),
                        const PromoCard(
                          title: 'Valyuta ayirboshlash',
                          subtitle: 'Eng yaxshi kursda onlayn konversiya',
                          buttonText: "Ko'rish",
                          gradient: AppColors.orangeGradient,
                          icon: Icons.currency_exchange_rounded,
                          buttonTextColor: Color(0xFFF97316),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),
                  const RecentTransactions(),
                  SizedBox(height: 24.h),
                  // Investment Card
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(17.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(24.r),
                      border: Border.all(color: const Color(0xFFDBEAFE)),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline_rounded, color: AppColors.primary, size: 22.w),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Investitsiya portfelini ko'rib chiqing",
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                "Yangi imkoniyatlar bilan tanishing va daromadingizni oshiring.",
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 12.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 120.h), // Extra space for bottom nav
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
