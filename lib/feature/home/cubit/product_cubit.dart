import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:online_store/feature/home/data/model/product_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitial());

  final supabase = Supabase.instance.client;

  Future<void> getAllProducts() async {
    emit(ProductLoading());
    try {
      final response = await supabase
          .from("products")
          .select()
          .order("created_at", ascending: false);

      final products = response
          .map<ProductModel>((e) => ProductModel.fromJson(e))
          .toList();

      emit(ProductSuccess(products: products));
    } catch (e) {
      emit(ProductError(message: e.toString()));
    }
  }

  addProducts({
    required String name,
    required num price, //
    required String image,
    required String size,
    required String category,
    required String description,
    required int quantity,
    required int reviews,
  }) async {
    emit(ProductLoading());
    try {
      await supabase.from("products").insert({
        "name": name,
        "price": price,
        "image": image,
        "size": size,
        "categoey": category,
        "detail": description,
        "quantity": quantity,
        "review": reviews,
      });
      emit(AddProductSuccess());
      await getAllProducts();
    } catch (e) {
      emit(ProductError(message: e.toString()));
    }
  }
}
