import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import 'checkout_screen.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cart = context.watch<CartProvider>();
    final inCart = cart.isInCart(product.id);

    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 320,
                pinned: true,
                backgroundColor: cs.surface,
                elevation: 0,
                scrolledUnderElevation: 0,
                foregroundColor: cs.onSurface,
                leading: Padding(
                  padding: const EdgeInsets.all(10),
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      decoration: BoxDecoration(
                        color: cs.surface,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black
                                  .withOpacity(isDark ? 0.4 : 0.12),
                              blurRadius: 8)
                        ],
                      ),
                      child: Icon(Icons.arrow_back_ios_rounded,
                          size: 18, color: cs.onSurface),
                    ),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: GestureDetector(
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const CheckoutScreen())),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: cs.surface,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black
                                        .withOpacity(isDark ? 0.4 : 0.12),
                                    blurRadius: 8)
                              ],
                            ),
                            child: Icon(Icons.shopping_bag_outlined,
                                size: 20, color: cs.primary),
                          ),
                          if (cart.itemCount > 0)
                            Positioned(
                              top: -3,
                              right: -3,
                              child: Container(
                                width: 16,
                                height: 16,
                                decoration: BoxDecoration(
                                    color: cs.secondary,
                                    shape: BoxShape.circle),
                                child: Center(
                                  child: Text('${cart.itemCount}',
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 9,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Hero(
                    tag: 'product-image-${product.id}',
                    child: Image.network(
                      product.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: cs.surfaceVariant,
                        child: Icon(Icons.image_rounded,
                            size: 80, color: cs.onSurfaceVariant),
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  decoration: BoxDecoration(
                    color: cs.surface,
                    borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(28)),
                  ),
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 5),
                            decoration: BoxDecoration(
                              color: cs.primary.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(product.category,
                                style: TextStyle(
                                    color: cs.primary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600)),
                          ),
                          Row(
                            children: [
                              const Icon(Icons.star_rounded,
                                  color: Color(0xFFFBBF24), size: 18),
                              const SizedBox(width: 4),
                              Text('${product.rating}',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                      color: cs.onSurface)),
                              Text(' (${product.reviewCount})',
                                  style: TextStyle(
                                      color: cs.onSurfaceVariant,
                                      fontSize: 13)),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(product.name,
                          style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: cs.onSurface,
                              height: 1.2)),
                      const SizedBox(height: 12),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text('\$${product.price.toStringAsFixed(2)}',
                              style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: cs.primary)),
                          if (product.originalPrice != null) ...[
                            const SizedBox(width: 10),
                            Text(
                                '\$${product.originalPrice!.toStringAsFixed(2)}',
                                style: TextStyle(
                                    fontSize: 17,
                                    color: cs.onSurfaceVariant,
                                    decoration: TextDecoration.lineThrough)),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: cs.secondary.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(7),
                              ),
                              child: Text(
                                  '-${product.discountPercent}% OFF',
                                  style: TextStyle(
                                      color: cs.secondary,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 22),
                      Divider(height: 1, color: cs.surfaceVariant),
                      const SizedBox(height: 22),
                      Text('Descripción',
                          style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: cs.onSurface)),
                      const SizedBox(height: 10),
                      Text(product.description,
                          style: TextStyle(
                              fontSize: 14,
                              color: cs.onSurfaceVariant,
                              height: 1.75)),
                      const SizedBox(height: 24),
                      Text('Beneficios',
                          style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: cs.onSurface)),
                      const SizedBox(height: 12),
                      _buildBenefits(cs),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: _buildBottomBar(context, cs, cart, inCart),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefits(ColorScheme cs) {
    final items = [
      {'icon': Icons.local_shipping_outlined, 'text': 'Envío\ngratis +\$50'},
      {'icon': Icons.replay_outlined, 'text': 'Devolución\n30 días'},
      {'icon': Icons.verified_outlined, 'text': 'Garantía\noficial'},
    ];
    return Row(
      children: items.map((f) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.only(right: 8),
            padding:
            const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
            decoration: BoxDecoration(
              color: cs.surfaceVariant,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: cs.onSurface.withOpacity(0.08)),
            ),
            child: Column(
              children: [
                Icon(f['icon'] as IconData, color: cs.primary, size: 22),
                const SizedBox(height: 6),
                Text(f['text'] as String,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 11,
                        color: cs.onSurfaceVariant,
                        height: 1.4,
                        fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildBottomBar(
      BuildContext context, ColorScheme cs, CartProvider cart, bool inCart) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      decoration: BoxDecoration(
        color: cs.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.4 : 0.08),
            blurRadius: 20,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Precio total',
                  style: TextStyle(
                      fontSize: 12, color: cs.onSurfaceVariant)),
              Text('\$${product.price.toStringAsFixed(2)}',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: cs.onSurface)),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                if (inCart) {
                  cart.removeItem(product.id);
                } else {
                  cart.addItem(product);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Row(children: [
                        Icon(Icons.check_circle, color: Colors.white, size: 16),
                        SizedBox(width: 8),
                        Text('¡Agregado al carrito!'),
                      ]),
                      backgroundColor: cs.primary,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      action: SnackBarAction(
                        label: 'Ver',
                        textColor: Colors.white,
                        onPressed: () => Navigator.push(context,
                            MaterialPageRoute(
                                builder: (_) => const CheckoutScreen())),
                      ),
                    ),
                  );
                }
              },
              icon: Icon(
                  inCart
                      ? Icons.remove_shopping_cart_outlined
                      : Icons.add_shopping_cart_outlined,
                  size: 18),
              label: Text(
                inCart ? 'Quitar del carrito' : 'Agregar al carrito',
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 15),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor:
                inCart ? cs.error : cs.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
