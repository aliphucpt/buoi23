import 'package:flutter/material.dart';

import '../data/shoe_data.dart';
import '../database/db_helper.dart';
import '../models/shoe.dart';
import '../widgets/cart_item.dart';
import '../widgets/shoe_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Shoe> cart = [];

  @override
  void initState() {
    super.initState();

    loadCart();
  }

  Future<void> loadCart() async {
    List<Shoe> data =
    await DBHelper.getCart();

    setState(() {
      cart = data;
    });
  }

  Future<void> addToCart(
      Shoe shoe) async {
    await DBHelper.insertShoe(shoe);

    await loadCart();
  }

  Future<void> removeFromCart(
      int id) async {
    await DBHelper.deleteShoe(id);

    await loadCart();
  }

  double getTotal() {
    double total = 0;

    for (var item in cart) {
      total +=
          item.price * item.quantity;
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xfff3edf5),

      appBar: AppBar(
        backgroundColor: Colors.blue,

        centerTitle: true,

        title: const Text(
          'Shoe Store',

          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(10),

            child: Align(
              alignment: Alignment.centerLeft,

              child: Text(
                'Giỏ hàng',

                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          SizedBox(
            height: 360,

            child: ListView.builder(
              itemCount: cart.length,

              itemBuilder:
                  (context, index) {
                return CartItem(
                  shoe: cart[index],

                  onDelete: () {
                    removeFromCart(
                      cart[index].id!,
                    );
                  },
                );
              },
            ),
          ),

          Padding(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 5,
            ),

            child: Row(
              mainAxisAlignment:
              MainAxisAlignment
                  .spaceBetween,

              children: [
                const Text(
                  'Tổng tiền:',

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                Text(
                  '${getTotal().toStringAsFixed(2)} \$',

                  style: const TextStyle(
                    fontSize: 22,
                    color: Colors.red,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const Divider(),

          const Padding(
            padding: EdgeInsets.all(8),

            child: Align(
              alignment: Alignment.centerLeft,

              child: Text(
                'Danh sách giày',

                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          SizedBox(
            height: 220,

            child: ListView.builder(
              scrollDirection:
              Axis.horizontal,

              itemCount:
              shoeList.length,

              itemBuilder:
                  (context, index) {
                return ShoeCard(
                  shoe:
                  shoeList[index],

                  onAdd: () async {
                    await addToCart(
                      shoeList[index],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}