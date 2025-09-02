import 'package:Bookly/Features/Home/data/models/home_models.dart';
import 'package:Bookly/Features/Home/presentation/view/widget/BookRait.dart';
import 'package:Bookly/Features/Home/presentation/view/widget/Custom_List_view.dart';
import 'package:Bookly/core/ultis/Style.dart';
import 'package:Bookly/core/ultis/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BookListViewItem extends StatelessWidget {
  const BookListViewItem({super.key, required this.ModelBook});

  final BookModel ModelBook;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: GestureDetector(
        onTap: () {
          GoRouter.of(
            context,
          ).push(AppRouter.KBookDetailsView, extra: ModelBook);
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomBookImage(
              imageUrl: ModelBook.volumeInfo.imageLinks.thumbnail,
            ),
            const SizedBox(width: 20), // Reduced from 30 to 20
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0), // Reduced from 10.0 to 8.0
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ModelBook.volumeInfo.title,
                      style: Styles.textStyle18, // Changed from textStyle20 to textStyle18
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      ModelBook.volumeInfo.authors[0],
                      style: Styles.textStyle14, // Changed from textStyle16 to textStyle14
                    ),
                    const SizedBox(height: 8), // Reduced from 10 to 8
                    Row(
                      children: [
                        Text(
                          "Free",
                          style: Styles.textStyle18.copyWith( // Changed from textStyle20 to textStyle18
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        BookRait(
                          rating: ModelBook.volumeInfo.averageRating,
                          count: ModelBook.volumeInfo.pageCount,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
