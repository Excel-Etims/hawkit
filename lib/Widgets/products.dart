
class Product {
  final String imageUrl;
  final String category;
  final String title;
  final int price;
  final int? originalPrice;
  final int? discount;
  final int likes;
  final int views;
  final int comments;

  Product({
    required this.imageUrl,
    required this.category,
    required this.title,
    required this.price,
    this.originalPrice,
    this.discount,
    required this.likes,
    required this.views,
    required this.comments,
  });
}

final List<Product> products = [
  Product(
    imageUrl:
        'https://picsum.photos/200/300?random=1',
    category: 'Other Categories',
    title: 'FOR JUST ₦5,000, I\'m teaching people how to create amazing AI-powered content, build automated systems, and transform their digital presence with cutting-edge artificial intelligence tools',
    price: 5000,
    originalPrice: 9067,
    discount: 44,
    likes: 11,
    views: 17840,
    comments: 0,
  ),
  Product(
    imageUrl:
        'https://picsum.photos/200/300?random=2',
    category: 'Other Categories',
    title: 'How to become successful though making dollars 💵💵💵 - Complete guide to financial freedom, passive income streams, and building wealth from anywhere in the world',
    price: 1500,
    originalPrice: 2206,
    discount: 67,
    likes: 18,
    views: 20680,
    comments: 0,
  ),
  Product(
    imageUrl:
        'https://picsum.photos/200/300?random=3',
    category: 'Other Categories',
    title: 'Buy cheap solar generator for your home and businesses and save money on electricity bills while enjoying reliable backup power during outages and contributing to environmental sustainability',
    price: 250000,
    originalPrice: 325000,
    discount: 30,
    likes: 19,
    views: 18340,
    comments: 0,
  ),
  Product(
    imageUrl: 'https://picsum.photos/200/300?random=4',
    category: 'Entertainment',
    title: 'Watch interesting stories on YouTube featuring amazing real-life experiences, educational content, entertainment videos, and inspiring narratives from creators around the globe',
    price: 100,
    originalPrice: 2670,
    discount: 96,
    likes: 30,
    views: 40200,
    comments: 0,
  ),
  Product(
    imageUrl: 'https://picsum.photos/200/300?random=5',
    category: 'Other Categories',
    title: 'Start earning money just by watching videos on TicTok',
    price: 1000,
    originalPrice: 3855,
    discount: 74,
    likes: 28,
    views: 48100,
    comments: 0,
  ),
  Product(
    imageUrl: 'https://picsum.photos/200/300?random=6',
    category: 'Other Categories',
    title: 'How to create a UK TicTok account legally without VPN',
    price: 1000,
    originalPrice: 3886,
    discount: 74,
    likes: 21,
    views: 33800,
    comments: 0,
  ),
];







// class ProductCard extends StatelessWidget {
//   final Product product;

//   ProductCard({required this.product});

//   String _formatNumber(int number) {
//     if (number >= 1000) {
//       double result = number / 1000;
//       return '${result.toStringAsFixed(result.truncateToDouble() == result ? 0 : 1)}k';
//     }
//     // return number.toString();
//   }

//   String _formatPrice(int price) {
//     return price.toString().replaceAllMapped(
//       RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
//       (Match m) => '${m[1]},',
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Product Image
//           ClipRRect(
//             borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
//             child: Container(
//               height: 120,
//               width: double.infinity,
//               color: Colors.grey[200],
//               child: Image.network(product.imageUrl, fit: BoxFit.cover),
//             ),
//           ),
      
//           // Make content scroll/flexible
//           Expanded(
//             child: Padding(
//               padding: EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Category Tag
//                   Row(
//                     children: [
//                       Icon(Icons.label, size: 12, color: Colors.grey[600]),
//                       SizedBox(width: 4),
//                       Expanded(
//                         child: Text(
//                           product.category,
//                           style: TextStyle(
//                             fontSize: 10,
//                             color: Colors.grey[600],
//                           ),
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 5),
      
//                   // Product Title
//                   Text(
//                     product.title,
//                     style: TextStyle(
//                       fontSize: 10,
//                       color: Colors.black87,
//                     ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                   ),
      
//                   SizedBox(height: 20,), 
//                   // Price Section
//                   Row(
//                     children: [
//                       Flexible(
//                         child: Text(
//                           '₦ ${_formatPrice(product.price)}',
//                           style: TextStyle(
//                             fontSize: 10,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black87,
//                           ),
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                       if (product.discount != null) ...[
//                         SizedBox(width: 8),
//                         Container(
//                           padding: EdgeInsets.symmetric(
//                             horizontal: 6,
//                             vertical: 2,
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.orange[100],
//                             borderRadius: BorderRadius.circular(4),
//                           ),
//                           child: Text(
//                             '${product.discount}%',
//                             style: TextStyle(
//                               fontSize: 10,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.orange[800],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ],
//                   ),
      
//                   if (product.originalPrice != null)
//                     Text(
//                       '₦ ${_formatPrice(product.originalPrice!)}',
//                       style: TextStyle(
//                         fontSize: 10,
//                         color: Colors.grey[500],
//                         decoration: TextDecoration.lineThrough,
//                       ),
//                       overflow: TextOverflow.ellipsis,
//                     ),
      
//                   SizedBox(height: 5),
      
//                   // Stats Row
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Flexible(
//                         child: _buildStat(
//                           Icons.thumb_up_outlined,
//                           '${product.likes} Likes',
//                         ),
//                       ),
//                       Flexible(
//                         child: _buildStat(
//                           Icons.visibility_outlined,
//                           '${_formatNumber(product.views)} Views',
//                         ),
//                       ),
//                       Flexible(
//                         child: _buildStat(
//                           Icons.comment_outlined,
//                           '${product.comments} Comments',
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
      
//           // View Product Button (fixed height at bottom)
//           SizedBox(
//             width: double.infinity,
//             child: OutlinedButton(
//               onPressed: () {},
//               style: OutlinedButton.styleFrom(
//                 side: BorderSide(color: Colors.grey[300]!),
//                 padding: EdgeInsets.symmetric(vertical: 8),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.vertical(
//                     bottom: Radius.circular(12),
//                   ),
//                 ),
//               ),
//               child: Text(
//                 'VIEW PRODUCT',
//                 style: TextStyle(
//                   fontSize: 10,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.grey[700],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStat(IconData icon, String label) {
//     return Row(
//       children: [
//         Icon(icon, size: 12, color: Colors.grey[600]),
//         SizedBox(width: 2),
//         Text(label, style: TextStyle(fontSize: 9, color: Colors.grey[600])),
//       ],
//     );
//   }
// }