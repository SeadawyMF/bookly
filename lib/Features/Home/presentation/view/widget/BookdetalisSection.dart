import 'package:Bookly/Features/Home/data/models/home_models.dart';
import 'package:Bookly/Features/Home/presentation/view/widget/BookRait.dart';
import 'package:Bookly/Features/Home/presentation/view/widget/Custom_List_view.dart';
import 'package:Bookly/core/ultis/Style.dart';
import 'package:flutter/material.dart';

class BookdetalisSection extends StatelessWidget {
  const BookdetalisSection(
      {super.key, required this.bookModel});

  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery
        .of(context)
        .size;
    return Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * .2),
            child: CustomBookImage(
              imageUrl: bookModel.volumeInfo.imageLinks?.thumbnail ?? '',
            ),
          ),
          const SizedBox(height: 40),
          Text(
            bookModel.volumeInfo.title ?? 'Book Name',
            style: Styles.textStyle30.copyWith(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 5),
          Opacity(
            opacity: .7,
            child: Text(
              bookModel.volumeInfo.authors?.isNotEmpty == true
                  ? bookModel.volumeInfo.authors![0]
                  : 'Unknown Author',
              style: Styles.textStyle18,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BookRait(
                rating: bookModel.volumeInfo.averageRating.toDouble() ?? 0.0,
                count: bookModel.volumeInfo.ratingsCount ?? 0,
              ),
            ],
          ),
          const SizedBox(height: 37),
        ]
    );
  }
}
