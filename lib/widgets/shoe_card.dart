import 'package:flutter/material.dart';
import '../models/shoe.dart';

class ShoeCard extends StatelessWidget {
  final Shoe shoe;
  final VoidCallback onAdd;

  const ShoeCard({
    super.key,
    required this.shoe,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 125,

      margin: const EdgeInsets.all(5),

      padding: const EdgeInsets.all(6),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(12),

        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 4,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [
          ClipRRect(
            borderRadius:
            BorderRadius.circular(10),

            child: Image.network(
              shoe.image,
              height: 78,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            shoe.name,

            maxLines: 2,

            overflow:
            TextOverflow.ellipsis,

            style: const TextStyle(
              fontWeight:
              FontWeight.bold,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            '${shoe.price} \$',

            style: const TextStyle(
              color: Colors.green,
              fontWeight:
              FontWeight.bold,
              fontSize: 13,
            ),
          ),

          const Spacer(),

          SizedBox(
            width: double.infinity,
            height: 32,

            child: ElevatedButton(
              onPressed: onAdd,

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                Colors.blue,

                foregroundColor:
                Colors.white,

                padding: EdgeInsets.zero,
              ),

              child: const Text(
                'Thêm vào giỏ',

                style: TextStyle(
                  fontSize: 10,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}