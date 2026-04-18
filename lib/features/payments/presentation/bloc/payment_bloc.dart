import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/payment_entities.dart';
import '../../domain/repositories/payment_repository.dart';

// Events
abstract class PaymentEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CategoriesLoadRequested extends PaymentEvent {}

class ServicesLoadRequested extends PaymentEvent {
  final String categoryId;
  ServicesLoadRequested(this.categoryId);
  @override
  List<Object?> get props => [categoryId];
}

class PaymentSubmitRequested extends PaymentEvent {
  final String serviceId;
  final double amount;
  final String accountId;
  PaymentSubmitRequested({required this.serviceId, required this.amount, required this.accountId});
  @override
  List<Object?> get props => [serviceId, amount, accountId];
}

// States
abstract class PaymentState extends Equatable {
  @override
  List<Object?> get props => [];
}

class PaymentInitial extends PaymentState {}
class PaymentLoading extends PaymentState {}
class CategoriesLoaded extends PaymentState {
  final List<PaymentCategory> categories;
  CategoriesLoaded(this.categories);
  @override
  List<Object?> get props => [categories];
}
class ServicesLoaded extends PaymentState {
  final List<PaymentService> services;
  ServicesLoaded(this.services);
  @override
  List<Object?> get props => [services];
}
class PaymentSuccess extends PaymentState {}
class PaymentFailure extends PaymentState {
  final String message;
  PaymentFailure(this.message);
  @override
  List<Object?> get props => [message];
}

// Bloc
class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentRepository _repository;

  PaymentBloc(this._repository) : super(PaymentInitial()) {
    on<CategoriesLoadRequested>(_onCategoriesLoadRequested);
    on<ServicesLoadRequested>(_onServicesLoadRequested);
    on<PaymentSubmitRequested>(_onPaymentSubmitRequested);
  }

  Future<void> _onCategoriesLoadRequested(CategoriesLoadRequested event, Emitter<PaymentState> emit) async {
    emit(PaymentLoading());
    try {
      final categories = await _repository.getCategories();
      emit(CategoriesLoaded(categories));
    } catch (e) {
      emit(PaymentFailure(e.toString()));
    }
  }

  Future<void> _onServicesLoadRequested(ServicesLoadRequested event, Emitter<PaymentState> emit) async {
    emit(PaymentLoading());
    try {
      final services = await _repository.getServices(event.categoryId);
      emit(ServicesLoaded(services));
    } catch (e) {
      emit(PaymentFailure(e.toString()));
    }
  }

  Future<void> _onPaymentSubmitRequested(PaymentSubmitRequested event, Emitter<PaymentState> emit) async {
    emit(PaymentLoading());
    try {
      await _repository.makePayment(event.serviceId, event.amount, event.accountId);
      emit(PaymentSuccess());
    } catch (e) {
      emit(PaymentFailure(e.toString()));
    }
  }
}
