import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../widgets/product_card.dart';
import 'cart_pages.dart';

class HomePage extends StatelessWidget {
  final List<Product> products = [
    Product(
      name: 'Watch',
      brand: 'Roles',
      price: 40,
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSUROFokumMG_AyNpfiv6S2Rk2mJ3rx9YDydA&s',
    ),
    Product(
      name: 'Airpods',
      brand: 'Apple',
      price: 333,
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcREztaKlPfYzTygKtZpTb2dydq3zxpGLbGJtg&s',
    ),
    Product(
      name: 'Hoodle',
      brand: 'Puma',
      price: 50,
      image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaICrLNxiTsU03J-4rFoItms2k6OeCPHcvEA&s~',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Products'),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Stack(
              children: [
                Icon(Icons.shopping_cart, color: Colors.white),
                Positioned(
                  right: 0,
                  child: Container(
                    padding: EdgeInsets.all(1),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    constraints: BoxConstraints(
                      minWidth: 12,
                      minHeight: 12,
                    ),
                    child: Text(
                      '3',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              ],
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => CartPage(products: products)),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ProductCard(product: products[index]);
        },
      ),
    );
  }
}