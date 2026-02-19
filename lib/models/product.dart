class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? originalPrice;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviewCount;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.imageUrl,
    required this.category,
    this.rating = 4.5,
    this.reviewCount = 100,
  });

  int? get discountPercent => originalPrice != null
      ? ((originalPrice! - price) / originalPrice! * 100).round()
      : null;
}

final List<Product> sampleProducts = [
  const Product(
    id: '1',
    name: 'Auriculares Bluetooth',
    description:
    'Auriculares inalámbricos premium con cancelación de ruido activa. Batería de 30 horas, sonido Hi-Fi y diseño ergonómico para uso prolongado.',
    price: 79.99,
    originalPrice: 99.99,
    imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500&h=500&fit=crop',
    category: 'Electrónica',
    rating: 4.8,
    reviewCount: 234,
  ),
  const Product(
    id: '2',
    name: 'Smartwatch Pro X',
    description:
    'Reloj inteligente con monitor cardíaco continuo, GPS integrado y resistencia al agua WR50. Pantalla AMOLED de 1.4 pulgadas.',
    price: 149.99,
    originalPrice: 189.99,
    imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500&h=500&fit=crop',
    category: 'Electrónica',
    rating: 4.6,
    reviewCount: 189,
  ),
  const Product(
    id: '3',
    name: 'Mochila Urbana 30L',
    description:
    'Mochila de 30L resistente al agua con compartimento acolchado para laptop de 15 pulgadas, múltiples bolsillos y espalda ergonómica.',
    price: 45.00,
    imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&h=500&fit=crop',
    category: 'Accesorios',
    rating: 4.4,
    reviewCount: 87,
  ),
  const Product(
    id: '4',
    name: 'Teclado Mecánico TKL',
    description:
    'Teclado TKL con switches blue táctiles, retroiluminación RGB personalizable y construcción en aluminio cepillado.',
    price: 89.99,
    originalPrice: 119.99,
    imageUrl: 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=500&h=500&fit=crop',
    category: 'Electrónica',
    rating: 4.7,
    reviewCount: 312,
  ),
  const Product(
    id: '5',
    name: 'Lámpara LED Escritorio',
    description:
    'Lámpara de escritorio con 5 niveles de intensidad, 3 temperaturas de color y base con cargador inalámbrico Qi.',
    price: 34.99,
    imageUrl: 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=500&h=500&fit=crop',
    category: 'Hogar',
    rating: 4.3,
    reviewCount: 156,
  ),
  const Product(
    id: '6',
    name: 'Botella Térmica 750ml',
    description:
    'Botella de acero inoxidable con doble pared al vacío. Mantiene bebidas frías 24h o calientes 12h. Libre de BPA.',
    price: 24.99,
    imageUrl: 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=500&h=500&fit=crop',
    category: 'Hogar',
    rating: 4.5,
    reviewCount: 203,
  ),
];
