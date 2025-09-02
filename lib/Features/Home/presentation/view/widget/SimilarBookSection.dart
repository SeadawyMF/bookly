import 'package:Bookly/Features/Home/data/models/home_models.dart';
import 'package:Bookly/Features/Home/presentation/view/widget/CustomAction.dart';
import 'package:Bookly/Features/Home/presentation/view/widget/SimilarBooksListView.dart';
import 'package:Bookly/core/ultis/Style.dart';
import 'package:flutter/material.dart';

class SimilarBookSection extends StatelessWidget {
  const SimilarBookSection({super.key, required this.modelBook});
  final BookModel modelBook;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BookAction(
          modelBook: modelBook,
        ),
        SizedBox(height: 50),
        Row(
          children: [
            Text(
              'You can also like',
              style: Styles.textStyle16.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        SizedBox(height: 12),
        SimilarBookListView(),
      ],
    );
  }
}

