import 'package:bloc_master/features/cart/ui/cart.dart';
import 'package:bloc_master/features/home/bloc/home_bloc.dart';
import 'package:bloc_master/features/home/ui/product_widget.dart';
import 'package:bloc_master/features/wishlist/ui/wish_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    homeBloc.add(HomeInitialEvent());
    super.initState();
  }

  final HomeBloc homeBloc = HomeBloc();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
        bloc: homeBloc,
        listenWhen: (previous, current) => current is HomeActionState,
        buildWhen: (previous, current) => current is! HomeActionState,
        listener: (context, state) {
          if (state is HomeNavigateToCartPageActionState) {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => Cart()));
          } else if (state is HomeNavigateToWishListActionState) {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => WishList()));
          } else if (state is HomeProductItemCartedActionState) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text("Item carted")));
          } else if (state is HomeProductItemWishlistedActionState) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text("Item wishlisted")));
          }
        },
        builder: (context, state) {
          if (state is HomeLoadingState) {
            return Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          } else if (state is HomeLoadedSuccessState) {
            final successState = state as HomeLoadedSuccessState;
            return Scaffold(
              appBar: AppBar(
                title: Text("Tutanjiko E-Commerce"),
                backgroundColor: Colors.teal,
                actions: [
                  IconButton(
                      onPressed: () {
                        homeBloc.add(HomeWishlistButtonNavigateEvent());
                      },
                      icon: Icon(Icons.favorite_border, color: Colors.white)),
                  IconButton(
                      onPressed: () {
                        homeBloc.add(HomeCartButtonNavigateEvent());
                      },
                      icon: Icon(Icons.shopping_cart_outlined,
                          color: Colors.white)),
                ],
              ),
              body: ListView.builder(
                  itemCount: successState.product.length,
                  itemBuilder: (context, index) {
                    return ProductWidget(
                        homeBloc: homeBloc,
                        productDataModel: successState.product[index]);
                  }),
            );
          } else if (state is HomeErrorState) {
            return Scaffold(
              body: Center(child: Text("Error!!!!!!!!!!!!")),
            );
          } else {
            return SizedBox();
          }
        });
  }
}
