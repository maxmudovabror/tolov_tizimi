import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../bloc/payment_bloc.dart';
import '../widgets/category_tile.dart';

class PaymentCatalogScreen extends StatefulWidget {
  const PaymentCatalogScreen({super.key});

  @override
  State<PaymentCatalogScreen> createState() => _PaymentCatalogScreenState();
}

class _PaymentCatalogScreenState extends State<PaymentCatalogScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PaymentBloc>().add(CategoriesLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('To\'lov xizmatlari'),
      ),
      body: BlocBuilder<PaymentBloc, PaymentState>(
        builder: (context, state) {
          if (state is PaymentLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CategoriesLoaded) {
            return ListView.builder(
              padding: EdgeInsets.all(24.w),
              itemCount: state.categories.length,
              itemBuilder: (context, index) {
                final category = state.categories[index];
                return CategoryTile(
                  category: category,
                  onTap: () => context.push('/payments/category/${category.id}', extra: category.name),
                );
              },
            );
          } else if (state is PaymentFailure) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
    );
  }
}
