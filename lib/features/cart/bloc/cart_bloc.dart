import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bloc_master/data/cart_items.dart';
import 'package:meta/meta.dart';

import '../../home/models/home_product_model.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartInitial()) {
    on<CartInitialEvent>(cartInitialEvent);
    on<CartRemoveFromCartEvent>(cartRemoveFromCartEvent);
  }

  FutureOr<void> cartInitialEvent(
      CartInitialEvent event, Emitter<CartState> emit) {
    emit(CartSuccessState(cartItem: cartItem));
  }

  FutureOr<void> cartRemoveFromCartEvent(
      CartRemoveFromCartEvent event, Emitter<CartState> emit) {
        cartItem.remove(event.productDataModel);
        emit(CartSuccessState(cartItem: cartItem));
  }
}
