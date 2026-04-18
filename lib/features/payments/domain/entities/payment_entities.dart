import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class PaymentCategory extends Equatable {
  final String id;
  final String name;
  final IconData icon;
  final Color color;

  const PaymentCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });

  @override
  List<Object?> get props => [id, name, icon, color];
}

class PaymentService extends Equatable {
  final String id;
  final String categoryId;
  final String name;
  final String? iconUrl;

  const PaymentService({
    required this.id,
    required this.categoryId,
    required this.name,
    this.iconUrl,
  });

  @override
  List<Object?> get props => [id, categoryId, name, iconUrl];
}
