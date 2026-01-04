import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_store/core/widget/custom_button.dart';
import 'package:online_store/core/widget/custom_text_feild.dart';
import 'package:online_store/feature/home/cubit/product_cubit.dart';

class AddProducts extends StatelessWidget {
  final productName = TextEditingController();
  final productPrice = TextEditingController();
  final productSize = TextEditingController();
  final productImage = TextEditingController();
  final productDescription = TextEditingController();
  final productCategory = TextEditingController();
  final productReviews = TextEditingController();
  final productQuantity = TextEditingController();

  final formKey = GlobalKey<FormState>();

  AddProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Products"), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: formKey,
            child: BlocConsumer<ProductCubit, ProductState>(
              listener: (context, state) {
                if (state is AddProductSuccess) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Product Added Successfully")),
                  );
                  Navigator.of(context).pop();
                }
                if (state is ProductError) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              builder: (context, state) {
                return Column(
                  spacing: 10,
                  children: [
                    CustomTextFeild(
                      controller: productName,
                      hintText: "Text Type Product Name",
                      labelText: "Product Name",
                    ),
                    CustomTextFeild(
                      controller: productPrice,
                      hintText: "Number Type Product Price",
                      labelText: "Product price",
                    ),
                    CustomTextFeild(
                      controller: productSize,
                      hintText: "Text Type Product Size",
                      labelText: "Product Size",
                    ),
                    CustomTextFeild(
                      controller: productImage,
                      hintText: "Text Type Product Image",
                      labelText: "Product Image",
                    ),
                    CustomTextFeild(
                      controller: productDescription,
                      hintText: "Text Type Product Description",
                      labelText: "Product Description",
                    ),
                    CustomTextFeild(
                      controller: productCategory,
                      hintText: "Text Type Product Category",
                      labelText: "Product Category",
                    ),
                    CustomTextFeild(
                      controller: productReviews,
                      hintText: "Number Type Product Reviews",
                      labelText: "Product Reviews",
                    ),
                    CustomTextFeild(
                      controller: productQuantity,
                      hintText: "Number Type Product quantity",
                      labelText: "Product quantity",
                    ),
                    SizedBox(height: 100),
                    state is ProductLoading
                        ? CircularProgressIndicator()
                        : CustomButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                BlocProvider.of<ProductCubit>(
                                  context,
                                ).addProducts(
                                  name: productName.text,
                                  price: double.parse(productPrice.text),
                                  image: productImage.text,
                                  size: productSize.text,
                                  category: productCategory.text,
                                  description: productDescription.text,
                                  quantity: int.parse(productQuantity.text),
                                  reviews: int.parse(productReviews.text),
                                );
                              }
                            },
                            text: "Add Product",
                            radius: 10,
                          ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
