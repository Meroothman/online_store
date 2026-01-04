import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_store/core/theme/app_styles.dart';
import 'package:online_store/core/widget/custom_button.dart';
import 'package:online_store/feature/cart/cubit/cart/cart_cubit.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Cart"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              BlocProvider.of<CartCubit>(context).clearCart();
            },
            icon: Icon(Icons.cleaning_services_outlined),
          ),
        ],
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is CartSuccess) {
            if (state.items.isEmpty) {
              return Center(child: Text(" Cart is empty"));
            }
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemBuilder: (context, index) {
                        final item = state.items[index];
                        return ListTile(
                          leading: Image.network(
                            item.image,
                            height: 50,
                            width: 50,
                          ),
                          title: Text(
                            item.name,
                            style: AppStyles.bodyLarge,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${item.price} EGP",
                                style: AppStyles.bodyMedium,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                " Available ${item.avaibleQuantity}",
                                style: AppStyles.bodyMedium,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () {
                                  BlocProvider.of<CartCubit>(
                                    context,
                                  ).updateQuantity(
                                    cartItemId: item.id,
                                    quantity: item.cartQuantity - 1,
                                  );
                                },
                                icon: Icon(Icons.remove),
                              ),
                              Text(item.cartQuantity.toString()),
                              IconButton(
                                onPressed: () {
                                  BlocProvider.of<CartCubit>(
                                    context,
                                  ).updateQuantity(
                                    cartItemId: item.id,
                                    quantity: item.cartQuantity + 1,
                                  );
                                },
                                icon: Icon(Icons.add),
                              ),
                              IconButton(
                                onPressed: () {
                                  BlocProvider.of<CartCubit>(
                                    context,
                                  ).removeItem(item.id);
                                },
                                icon: Icon(Icons.delete),
                              ),
                            ],
                          ),
                        );
                      },
                      itemCount: state.items.length,
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                    ),
                  ),
                  CustomButton(
                    onPressed: () {},
                    radius: 10,
                    text:
                        "Total Price ${state.totalprice.toStringAsFixed(2)} EGP",
                  ),
                ],
              ),
            );
          }
          if (state is CartError) {
            return Center(child: Text(state.message));
          }
          return SizedBox();
        },
      ),
    );
  }
}
