import 'package:Bookly/core/ultis/Style.dart';
import 'package:flutter/material.dart';

class CustomError extends StatelessWidget {
  CustomError({super.key, required this.errorMassage});

  String errorMassage;

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Text(
            errorMassage,
            style: Styles.textStyle18
        )
    );
  }
}
