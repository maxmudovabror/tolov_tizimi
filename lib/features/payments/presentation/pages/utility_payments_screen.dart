import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../bloc/payment_bloc.dart';
import '../widgets/service_tile.dart';

class UtilityPaymentsScreen extends StatefulWidget {
  final String categoryId;
  final String categoryName;

  const UtilityPaymentsScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  State<UtilityPaymentsScreen> createState() => _UtilityPaymentsScreenState();
}

class _UtilityPaymentsScreenState extends State<UtilityPaymentsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PaymentBloc>().add(ServicesLoadRequested(widget.categoryId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName),
      ),
      body: BlocBuilder<PaymentBloc, PaymentState>(
        builder: (context, state) {
          if (state is PaymentLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ServicesLoaded) {
            return ListView.builder(
              padding: EdgeInsets.all(24.w),
              itemCount: state.services.length,
              itemBuilder: (context, index) {
                final service = state.services[index];
                return ServiceTile(
                  service: service,
                  onTap: () => context.push('/payments/input/${service.id}', extra: service.name),
                );
              },
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
