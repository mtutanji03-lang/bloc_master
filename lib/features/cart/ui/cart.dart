import 'package:bloc_master/features/cart/bloc/cart_bloc.dart';
import 'package:bloc_master/features/cart/ui/cart_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  final CartBloc cartBloc = CartBloc();
  @override
  void initState() {
    cartBloc.add(CartInitialEvent());
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cart Items"),
        backgroundColor: Colors.teal,
      ),
      body: BlocConsumer<CartBloc, CartState>(
        bloc: cartBloc,
        listener: (context, state) {

        },
        listenWhen: (previous, current) => current is CartActionState ,
        buildWhen: (previous, current) => current is !CartActionState,
        builder: (context, state) {
          if(state is CartSuccessState) {
            final successState = state as CartSuccessState;
            return ListView.builder(
                itemCount: successState.cartItem.length,
                itemBuilder: (context, index) {
                  return CartWidget(
                      cartBloc: cartBloc,
                      productDataModel: successState.cartItem[index]);
                });
          }else{
            return Container();
          }
        },
      ),
    );
  }
}
