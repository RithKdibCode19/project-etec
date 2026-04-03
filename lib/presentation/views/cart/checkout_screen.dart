import 'package:flutter/material.dart';
import 'package:frontend_project/data/models/address.dart';
import 'package:frontend_project/data/models/payment.dart';
import 'package:frontend_project/presentation/provider/cart_provider.dart';
import 'package:frontend_project/presentation/widgets/custom_addressbadage.dart';
import 'package:frontend_project/presentation/widgets/custom_alert.dart';
import 'package:frontend_project/presentation/widgets/custom_button.dart';
import 'package:frontend_project/presentation/widgets/custom_icon.dart';
import 'package:frontend_project/presentation/widgets/custom_paymentbadage.dart';
import 'package:provider/provider.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final List<AddressModel> addresses = [
    AddressModel(
      title: "Home Address",
      phone: "(+855)97 985 7614",
      address: "chreykoang, chaomchao2, pursenchey, phnom penh",
    ),
    AddressModel(
      title: "Office Address",
      phone: "(+855)97 985 7614",
      address: "phnompenhtmey, phnompenhtmey, sensokh, phnom penh",
    ),
  ];
  final List<PaymentModel> payments = [
    PaymentModel(
      title: "ABA Bank",
      image:
          "https://i.pinimg.com/736x/66/9f/bd/669fbd331c3690db9d45b7f945fc786f.jpg",
    ),
    PaymentModel(
      title: "Acleda Bank",
      image:
          "https://i.pinimg.com/736x/8e/3a/11/8e3a117e5f1a302aba60c1f6f3e3c64e.jpg",
    ),
    PaymentModel(
      title: "Cash on Delivery",
      image:
          "https://i.pinimg.com/1200x/ba/3a/34/ba3a34ee737967a6fc74bf886c231b40.jpg",
    ),
  ];
  bool isSelected = false;
  int selectIndex = 0;
  int selectAddressIndex = 0;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final cartProvider = context.read<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: Text("Checkout"), centerTitle: true, elevation: 2),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: addresses.length,
                itemBuilder: (context, index) {
                  final ad = addresses[index];
                  return Container(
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
                          child: CustomIconQuantity.icon(
                            context,
                            (selectAddressIndex == index)
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            () {
                              setState(() {
                                selectAddressIndex = index;
                              });
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: CustomAddressbadage(
                            onTap: () {
                              setState(() {
                                selectAddressIndex = index;
                              });
                            },
                            title: ad.title,
                            phone: ad.phone,
                            address: ad.address,
                          ),
                        ),
                        Spacer(),
                        CustomIconQuantity.icon(context, Icons.edit, () {}),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Payment Method",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: payments.length,
                itemBuilder: (context, index) {
                  final item = payments[index];

                  return Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: CustomPaymentbadage(
                      imageUri: item.image,
                      title: item.title,
                      isSelected: selectIndex == index,
                      iconData: selectIndex == index
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off,
                      onTap: () {
                        setState(() {
                          selectIndex = index;
                        });
                      },
                    ),
                  );
                },
              ),
            ),
          ],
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
                        Text(
                          "\$${cartProvider.subTotal().toStringAsFixed(2)}",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                    CustomButton(
                      label: "Checkout",
                      onPressed: () {
                        CustomAlert.show(
                          context,
                          "Feature is comming!",
                          colorScheme.error,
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
