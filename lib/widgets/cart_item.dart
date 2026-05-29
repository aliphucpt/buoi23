import 'package:flutter/material.dart';
import '../models/shoe.dart';

class CartItem extends StatelessWidget {
  final Shoe shoe;
  final VoidCallback onDelete;

  const CartItem({
    super.key,
    required this.shoe,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),

      child: Padding(
        padding: const EdgeInsets.all(10),

        child: Row(
          children: [
            ClipRRect(
              borderRadius:
              BorderRadius.circular(10),

              child: Image.network(
                shoe.image,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [
                  Text(
                    shoe.name,

                    style: const TextStyle(
                      fontWeight:
                      FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Row(
                    children: [
                      Text(
                        'Giá: ${shoe.price} \$',

                        style: const TextStyle(
                          color: Colors.green,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const Spacer(),

                      Text(
                        'Số lượng: ${shoe.quantity}',

                        style: const TextStyle(
                          color: Colors.blue,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            IconButton(
              padding: EdgeInsets.zero,

              constraints:
              const BoxConstraints(),

              onPressed: onDelete,

              icon: const Icon(
                Icons.delete,
                color: Colors.red,
                size: 26,
              ),
            ),
          ],
        ),
      ),
    );
  }
}