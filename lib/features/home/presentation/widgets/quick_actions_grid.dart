import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: _QuickActionItem(
            icon: Icons.swap_horiz_rounded,
            label: "O'tkazmalar",
            onTap: () {},
          ),
        ),
        Expanded(
          child: _QuickActionItem(
            icon: Icons.qr_code_2_rounded,
            label: "QR to'lov",
            onTap: () {},
          ),
        ),
        Expanded(
          child: _QuickActionItem(
            icon: Icons.account_balance_wallet_outlined,
            label: "To'lovlar",
            onTap: () {},
          ),
        ),
        Expanded(
          child: _QuickActionItem(
            icon: Icons.more_horiz_rounded,
            label: "Ko'proq",
            onTap: () {},
          ),
        ),
      ],
    );
  }
}

class _QuickActionItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56.w,
            height: 56.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(32.r),
              border: Border.all(color: const Color(0xFFF3F4F6)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                  spreadRadius: -2,
                ),
              ],
            ),
            child: Icon(
              icon,
              color: const Color(0xFF4B5563),
              size: 20.w,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: TextStyle(
              color: const Color(0xFF4B5563),
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
