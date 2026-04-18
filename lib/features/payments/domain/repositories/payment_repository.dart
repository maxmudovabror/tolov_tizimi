import 'package:flutter/material.dart';
import '../entities/payment_entities.dart';

abstract class PaymentRepository {
  Future<List<PaymentCategory>> getCategories();
  Future<List<PaymentService>> getServices(String categoryId);
  Future<void> makePayment(String serviceId, double amount, String accountId);
}

class MockPaymentRepositoryImpl implements PaymentRepository {
  @override
  Future<List<PaymentCategory>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      const PaymentCategory(id: '1', name: 'Kommunal to\'lovlar', icon: Icons.home_work_outlined, color: Color(0xFF3B82F6)),
      const PaymentCategory(id: '2', name: 'Mobil aloqa', icon: Icons.phone_android_rounded, color: Color(0xFF10B981)),
      const PaymentCategory(id: '3', name: 'Internet', icon: Icons.wifi_rounded, color: Color(0xFF6366F1)),
      const PaymentCategory(id: '4', name: 'Davlat xizmatlari', icon: Icons.account_balance_rounded, color: Color(0xFFF59E0B)),
      const PaymentCategory(id: '5', name: 'Televideniye', icon: Icons.tv_rounded, color: Color(0xFFEF4444)),
      const PaymentCategory(id: '6', name: 'Xayriya', icon: Icons.favorite_outline_rounded, color: Color(0xFFEC4899)),
    ];
  }

  @override
  Future<List<PaymentService>> getServices(String categoryId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (categoryId == '1') {
      return [
        const PaymentService(id: 's1', categoryId: '1', name: 'Elektr energiyasi'),
        const PaymentService(id: 's2', categoryId: '1', name: 'Tabiiy gaz'),
        const PaymentService(id: 's3', categoryId: '1', name: 'Issiq suv'),
        const PaymentService(id: 's4', categoryId: '1', name: 'Sovuq suv'),
        const PaymentService(id: 's5', categoryId: '1', name: 'Chiqindi (Mahsustrans)'),
      ];
    }
    return [];
  }

  @override
  Future<void> makePayment(String serviceId, double amount, String accountId) async {
    await Future.delayed(const Duration(seconds: 2));
  }
}
