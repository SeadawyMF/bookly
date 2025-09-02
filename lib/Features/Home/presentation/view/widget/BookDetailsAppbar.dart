import 'package:flutter/material.dart';

class BookDetailsAppbar extends StatelessWidget {
  const BookDetailsAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          iconSize: 25,
          onPressed: (){
            Navigator.pop(context);
          },
          icon: Icon(Icons.close),
        ),
        IconButton(
            iconSize: 30,
            onPressed: (){},
            icon: Icon(Icons.shopping_cart_outlined)),
      ],
    );
  }
}