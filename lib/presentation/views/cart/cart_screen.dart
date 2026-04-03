import 'package:flutter/material.dart';
import 'package:frontend_project/presentation/provider/cart_provider.dart';
import 'package:frontend_project/presentation/views/cart/checkout_screen.dart';
import 'package:frontend_project/presentation/widgets/custom_button.dart';
import 'package:frontend_project/presentation/widgets/custom_icon.dart';
import 'package:frontend_project/presentation/widgets/custom_text.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final cartProvider = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: Text("Cart"), centerTitle: true, elevation: 2),
      body: (cartProvider.cartItem.isEmpty)
          ? Center(child: Text("Cart is Empty"))
          : Padding(
              padding: const EdgeInsets.all(5.0),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: cartProvider.cartItem.length,
                itemBuilder: (context, index) {
                  final cart = cartProvider.cartItem[index];
                  return Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Dismissible(
                      key: ValueKey(cart.id),
                      direction: DismissDirection.endToStart,
                      onDismissed: (direction) => setState(() {
                        cartProvider.removeItem(index);
                      }),
                      background: Container(color: Colors.red),
                      child: Container(
                        width: double.infinity,
                        height: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: colorScheme.onInverseSurface,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ClipRRect(
                                borderRadius: BorderRadiusGeometry.circular(12),
                                child: Image.network(
                                  cart.image,
                                  width: 75,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SizedBox(
                                width: 180,
                                child: Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CustomTextTitle.textTite(cart.title),
                                      CustomTextPrice.textPrice(
                                        "\$${cart.price}",
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            CustomIconQuantity.icon(
                              context,
                              Icons.remove_circle_outline,
                              () {
                                cartProvider.decrement(index);
                              },
                            ),
                            Text("${cart.qty}"),
                            CustomIconQuantity.icon(
                              context,
                              Icons.add_circle_outline,
                              () {
                                cartProvider.increment(index);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
      bottomNavigationBar: (cartProvider.cartItem.isEmpty)
          ? null
          : Container(
              width: double.infinity,
              height: 130,
              color: colorScheme.onInverseSurface,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Total: ",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        CustomTextPrice.textPrice(
                          "\$${cartProvider.subTotal().toStringAsFixed(2)}",
                        ),
                      ],
                    ),
                    CustomButton(
                      label: "Checkout",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CheckoutScreen(),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 5),
                  ],
                ),
              ),
            ),
    );
  }
}
