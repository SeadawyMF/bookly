import 'package:Bookly/core/ultis/Style.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class BookRait extends StatelessWidget {
  const BookRait({
    super.key,
    this.mainAxisAlignment = MainAxisAlignment.start,
    required this.rating,
    required this.count,
  });

  final MainAxisAlignment mainAxisAlignment;
  final double? rating;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(size: 20, FontAwesomeIcons.solidStar, color: Colors.amber),
        const SizedBox(width: 7),
        Text(
        rating != null ? rating!.toString() : '0.0.0',
          style: Styles.textStyle20.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 5),
        Opacity(
          opacity: .5,
          child: Text(
            '($count)'.toString(),
            style: Styles.textStyle18.copyWith(color: const Color(0xFFEEEEEE)),
          ),
        ),
      ],
    );
  }
}
