import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_bc/features/home/cubit/home_cubit.dart';
import 'package:store_bc/features/home/cubit/home_state.dart';
import 'package:store_bc/features/home/screens/widgets/product_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // @override
  // void initState() {
  //   super.initState();
  //   HomeCubit cubit =HomeCubit.get( context);
  //   cubit.getProducts();
  //   }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getProducts(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
            child: BlocBuilder<HomeCubit, HomeState>(
              buildWhen: (previous, current) =>
                  current is LoadingHomeState ||
                  current is SuccessHomeState ||
                  current is ErrorHomeState,
              builder: (context, state) {
                final cubit = HomeCubit.get(context);
                return state is LoadingHomeState
                    ? Center(child: CircularProgressIndicator())
                    : state is ErrorHomeState
                    ? Center(child: Text('Error: ${state.errorMessage}'))
                    : GridView.builder(
                        itemCount: cubit.products?.product?.length ?? 0,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.65,
                          crossAxisSpacing: 18,
                          mainAxisSpacing: 32,
                        ),
                        itemBuilder: (context, index) {
                          return ProductWidgets(
                            product: cubit.products!.product![index],
                          );
                        },
                      );
              },
            ),
          ),
        ),
      ),
    );
  }
}
