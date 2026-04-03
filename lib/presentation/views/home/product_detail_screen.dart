import 'package:flutter/material.dart';
import 'package:frontend_project/data/models/product.dart';
import 'package:frontend_project/presentation/provider/cart_provider.dart';
import 'package:frontend_project/presentation/widgets/custom_alert.dart';
import 'package:frontend_project/presentation/widgets/custom_button.dart';
import 'package:frontend_project/presentation/widgets/custom_icon.dart';
import 'package:frontend_project/presentation/widgets/custom_ratingbadge.dart';
import 'package:frontend_project/presentation/widgets/custom_specstable.dart';
import 'package:frontend_project/presentation/widgets/custom_text.dart';
import 'package:provider/provider.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int qty = 0;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ─── App Bar with Hero image ─────────────────────────────────────
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: colorScheme.surface,
            leading: Padding(
              padding: EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: Colors.white.withOpacity(0.85),
                child: IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.black87),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'product-image-${widget.product.id}',
                child: Image.network(
                  widget.product.image,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) =>
                      Icon(Icons.broken_image, size: 80),
                ),
              ),
            ),
          ),

          // ─── Content ────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category chip
                  Chip(
                    label: Text(
                      widget.product.category,
                      style: TextStyle(
                        color: colorScheme.onPrimary,
                        fontSize: 12,
                      ),
                    ),
                    backgroundColor: colorScheme.primary,
                    padding: EdgeInsets.symmetric(horizontal: 4),
                  ),

                  SizedBox(height: 8),

                  // Title
                  Text(
                    widget.product.title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 12),

                  // Price + Rating Row
                  Row(
                    children: [
                      CustomTextPrice.textPrice(
                        "\$${widget.product.price.toStringAsFixed(2)}",
                      ),
                      Spacer(),
                      CustomRatingbadge(
                        rate: widget.product.rating.rate,
                        count: widget.product.rating.count,
                      ),
                    ],
                  ),

                  Divider(height: 32),

                  // Description
                  Text(
                    "Description",
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    widget.product.description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),

                  Divider(height: 32),

                  // Specs section
                  Text(
                    "Specifications",
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 12),
                  CustomSpecstable(specs: widget.product.specs),

                  SizedBox(height: 100), // space for bottom button
                ],
              ),
            ),
          ),
        ],
      ),

      // ─── Add to Cart Bottom Bar ──────────────────────────────────────────
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Row(
            children: [
              // Wishlist button
              CustomIcon(
                iconData: Icons.remove,
                onPressed: () {
                  setState(() {
                    if (qty > 0) {
                      qty--;
                    }
                  });
                },
              ),
              SizedBox(width: 12),

              CustomTextQty(text: "$qty"),

              SizedBox(width: 12),

              CustomIcon(
                iconData: Icons.add,
                onPressed: () {
                  setState(() {
                    qty++;
                  });
                },
              ),
              SizedBox(width: 12),

              // Add to Cart button
              Expanded(
                child: CustomButton(
                  label: "Add to Cart",
                  onPressed: () {
                    if (qty <= 0) {
                      CustomAlert.show(
                        context,
                        "Quantity must be better than 0!",
                        colorScheme.error,
                      );
                    } else {
                      // Add to cart
                      context.read<CartProvider>().addToCart(
                        Product(
                          id: widget.product.id,
                          title: widget.product.title,
                          price: widget.product.price,
                          description: widget.product.description,
                          category: widget.product.category,
                          image: widget.product.image,
                          rating: widget.product.rating,
                          specs: widget.product.specs,
                          qty: qty,
                        ),
                      );
                      CustomAlert.show(
                        context,
                        "${widget.product.title} added to cart!",
                        colorScheme.primary,
                      );

                      Navigator.pop(context);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
