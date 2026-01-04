import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:online_store/feature/cart/data/model/cart_item_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final supabase = Supabase.instance.client;

  Future<Map<String, dynamic>> getOrCreateCart(String userId) async {
    final existingCart = await supabase
        .from("carts")
        .select()
        .eq("user_id", userId)
        .maybeSingle();

    if (existingCart != null) return existingCart;

    return await supabase
        .from("carts")
        .insert({"user_id": userId})
        .select()
        .single();
  }

  double calcTotalPrice(List<CartItemModel> items) {
    return items.fold(
      0,
      (sum, item) => sum + (item.price * item.cartQuantity),
    );
  }

  Future<void> getCartItems() async {
    emit(CartLoading());
    try {
      final userId = supabase.auth.currentUser!.id;
      final cart = await getOrCreateCart(userId);

      final response = await supabase
          .from("cart_items")
          .select('''
            id,
            quanity,
            products(
              id,
              name,
              image,
              price,
              quantity
            )
          ''')
          .eq("cart_id", cart["id"]);

      final items = (response as List)
          .map((e) => CartItemModel.fromJson(e))
          .toList();

      emit(
        CartSuccess(
          items: items,
          totalprice: calcTotalPrice(items),
        ),
      );
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  Future<void> addToCart(int productId) async {
    try {
      final userId = supabase.auth.currentUser!.id;
      final cart = await getOrCreateCart(userId);

      final existingItem = await supabase
          .from("cart_items")
          .select('id, quanity')
          .eq("cart_id", cart["id"])
          .eq("product_id", productId)
          .maybeSingle();

      final product = await supabase
          .from("products")
          .select("quantity")
          .eq("id", productId)
          .single();

      final availableQuantity = product["quantity"] as int;

      if (existingItem != null) {
        if (existingItem["quanity"] >= availableQuantity) return;

        await supabase
            .from("cart_items")
            .update({"quanity": existingItem["quanity"] + 1})
            .eq("id", existingItem["id"]);
      } else {
        if (availableQuantity <= 0) return;

        await supabase.from("cart_items").insert({
          "cart_id": cart["id"],
          "product_id": productId,
          "quanity": 1,
        });
      }

      getCartItems();
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  Future<void> updateQuantity({
    required String cartItemId,
    required int quantity,
  }) async {
    if (state is! CartSuccess) return;

    final currentState = state as CartSuccess;
    final item =
        currentState.items.firstWhere((e) => e.id == cartItemId);

    if (quantity > item.avaibleQuantity) return;

    if (quantity <= 0) {
      await removeItem(cartItemId);
      return;
    }

    final updatedItems = currentState.items.map((e) {
      if (e.id == cartItemId) {
        return e.copyWith(cartQuantity: quantity);
      }
      return e;
    }).toList();

    emit(
      CartSuccess(
        items: updatedItems,
        totalprice: calcTotalPrice(updatedItems),
      ),
    );

    await supabase
        .from("cart_items")
        .update({"quanity": quantity})
        .eq("id", cartItemId);
  }

  Future<void> removeItem(String cartItemId) async {
    if (state is! CartSuccess) return;

    final currentState = state as CartSuccess;

    final updatedItems = currentState.items
        .where((e) => e.id != cartItemId)
        .toList();

    emit(
      CartSuccess(
        items: updatedItems,
        totalprice: calcTotalPrice(updatedItems),
      ),
    );

    await supabase
        .from("cart_items")
        .delete()
        .eq("id", cartItemId);
  }

  Future<void> clearCart() async {
    if (state is! CartSuccess) return;

    emit(CartSuccess(items: [], totalprice: 0));

    final userId = supabase.auth.currentUser!.id;
    final cart = await getOrCreateCart(userId);

    await supabase
        .from("cart_items")
        .delete()
        .eq("cart_id", cart["id"]);
  }
}
