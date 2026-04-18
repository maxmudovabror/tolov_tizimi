import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../bloc/payment_bloc.dart';

class PaymentInputScreen extends StatefulWidget {
  final String serviceId;
  final String serviceName;

  const PaymentInputScreen({
    super.key,
    required this.serviceId,
    required this.serviceName,
  });

  @override
  State<PaymentInputScreen> createState() => _PaymentInputScreenState();
}

class _PaymentInputScreenState extends State<PaymentInputScreen> {
  final _accountController = TextEditingController();
  final _amountController = TextEditingController();

  @override
  void dispose() {
    _accountController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.serviceName),
      ),
      body: BlocConsumer<PaymentBloc, PaymentState>(
        listener: (context, state) {
          if (state is PaymentSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('To\'lov muvaffaqiyatli amalga oshirildi!')),
            );
            context.go('/home');
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height - 
                             AppBar().preferredSize.height - 
                             MediaQuery.of(context).padding.top - 
                             MediaQuery.of(context).padding.bottom - 48.h,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      AppTextField(
                        label: 'Hisob raqami / Shartnoma',
                        hintText: 'Hisob raqamini kiriting',
                        controller: _accountController,
                        keyboardType: TextInputType.number,
                      ),
                      SizedBox(height: 20.h),
                      AppTextField(
                        label: 'To\'lov miqdori',
                        hintText: '0.00',
                        controller: _amountController,
                        keyboardType: TextInputType.number,
                        prefixText: 'UZS',
                      ),
                      const Spacer(),
                      SizedBox(height: 24.h),
                      AppButton(
                        text: 'To\'lov qilish',
                        isLoading: state is PaymentLoading,
                        onPressed: () {
                          final amount = double.tryParse(_amountController.text) ?? 0;
                          context.read<PaymentBloc>().add(
                                PaymentSubmitRequested(
                                  serviceId: widget.serviceId,
                                  amount: amount,
                                  accountId: _accountController.text,
                                ),
                              );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
