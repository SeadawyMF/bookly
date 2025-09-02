import 'package:Bookly/Features/Home/data/models/home_models.dart';
import 'package:Bookly/Features/Home/presentation/view/widget/BookDetailsAppbar.dart';
import 'package:Bookly/Features/Home/presentation/view/widget/BookdetalisSection.dart';
import 'package:Bookly/Features/Home/presentation/view/widget/SimilarBookSection.dart';
import 'package:flutter/material.dart';

class BookdetailsViewBody extends StatelessWidget {
  const BookdetailsViewBody({super.key, required this.bookModel});

  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              children: [
                const BookDetailsAppbar(),
                const SizedBox(height: 30),
                BookdetalisSection(
                  bookModel: bookModel,
                ),
                SimilarBookSection(
                  modelBook: bookModel,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
