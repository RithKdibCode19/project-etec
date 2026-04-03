import 'package:flutter/material.dart';
import 'package:frontend_project/data/models/product.dart';
import 'package:frontend_project/data/services/firebase_service.dart';
import 'package:frontend_project/presentation/provider/product_provider.dart';
import 'package:frontend_project/presentation/views/auth/login_screen.dart';
import 'package:frontend_project/presentation/views/cart/cart_screen.dart';
import 'package:frontend_project/presentation/views/home/product_detail_screen.dart';
import 'package:frontend_project/presentation/widgets/custom_icon.dart';
import 'package:frontend_project/presentation/widgets/custom_textfield.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();
  List<Product> _filteredProducts = [];

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<ProductProvider>().fetchProduct());
    searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    final provider = context.read<ProductProvider>();
    final query = searchController.text.toLowerCase();
    setState(() {
      _filteredProducts = provider.product
          .where((p) => p.title.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void dispose() {
    searchController.removeListener(_onSearchChanged);
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final provider = context.watch<ProductProvider>();

    // Sync filtered list when provider updates and search is empty
    final displayList = searchController.text.isEmpty
        ? provider.product
        : _filteredProducts;

    return Scaffold(
      appBar: AppBar(
        title: Text("Code Com"),
        automaticallyImplyLeading: false,
        centerTitle: true,
        elevation: 2,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomIcon(
              iconData: Icons.shopping_cart,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CartScreen()),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomIcon(
              iconData: Icons.logout,
              color: Colors.red,
              colorBorder: Colors.red,
              onPressed: () async {
                await FirebaseService().logout();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              },
            ),
          ),
        ],
      ),
      body: (provider.isLoading)
          ? Center(child: CircularProgressIndicator())
          : (provider.errorMessage != null)
          ? Center(child: Text(provider.errorMessage!))
          : Padding(
              padding: EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextfield(
                    controller: searchController,
                    iconData: Icons.search,
                    textLabel: "Search",
                  ),
                  SizedBox(height: 16),
                  Text(
                    "${displayList.length} Products",
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall?.copyWith(color: Colors.grey[600]),
                  ),
                  SizedBox(height: 8),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.72,
                      ),
                      itemCount: displayList.length,
                      itemBuilder: (context, index) {
                        final product = displayList[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ProductDetailScreen(product: product),
                              ),
                            );
                          },
                          child: Card(
                            clipBehavior: Clip.antiAlias,
                            elevation: 3,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Hero(
                                    tag: 'product-image-${product.id}',
                                    child: Image.network(
                                      product.image,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) =>
                                          Icon(Icons.broken_image, size: 60),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        product.title,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        "\$${product.price.toStringAsFixed(2)}",
                                        style: TextStyle(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.primary,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.star,
                                            size: 14,
                                            color: Colors.amber[700],
                                          ),
                                          SizedBox(width: 2),
                                          Text(
                                            product.rating.rate.toStringAsFixed(
                                              1,
                                            ),
                                            style: TextStyle(fontSize: 12),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
