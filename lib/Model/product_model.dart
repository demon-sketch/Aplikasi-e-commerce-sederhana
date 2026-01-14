class Product {
  final String id;
  final String title;
  final String price;
  final String image;
  final String description;
  final double rating;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.description,
    this.rating = 4.5,
  });
}

final List<Product> dummyProducts = [
  Product(
    id: "1",
    title: "Chanel No. 5",
    price: "Rp 1.000.000",
    image: "assets/channel.png",
    description: "N°5, esensi feminitas. Paduan floral-aldehida, dikemas dalam botol ikonik.",
    rating: 4.8,
  ),
  Product(
    id: "2",
    title: "Dior Sauvage",
    price: "Rp 1.850.000",
    image: "assets/Dior_Sauvage.png",
    description: "Sauvage adalah tindakan penciptaan yang terinspirasi oleh ruang terbuka lebar.",
    rating: 4.9,
  ),
  Product(
    id: "3",
    title: "Yves Saint Laurent",
    price: "Rp 1.500.000",
    image: "assets/Yves.png",
    description: "Parfum kebebasan, wewangian floral lavender yang sensual.",
    rating: 4.6,
  ),
];