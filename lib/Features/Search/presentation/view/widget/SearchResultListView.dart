import 'package:Bookly/Features/Home/data/models/book_volume.dart';
import 'package:Bookly/Features/Home/data/models/home_models.dart';
import 'package:Bookly/Features/Home/presentation/view/widget/BestSellerViewItem.dart';
import 'package:flutter/material.dart';

class SearchResultListView extends StatelessWidget {
  final List<BookVolume> books;

  const SearchResultListView({super.key, required this.books});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      itemCount: books.length,
      itemBuilder: (BuildContext context, int index) {
        final book = books[index];
        final bookModel = _convertToBookModel(book);

        // Calculate dynamic height based on book properties
        double itemHeight = _calculateItemHeight(bookModel);

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: SizedBox(
            height: itemHeight,
            child: BookListViewItem(
              ModelBook: bookModel,
            ),
          ),
        );
      },
    );
  }

  // Calculate height based on book properties
  double _calculateItemHeight(BookModel book) {
    // Base height
    double height = 125;

    // Add height for longer titles
    if (book.volumeInfo.title.length > 50) {
      height += 30;
    } else if (book.volumeInfo.title.length > 25) {
      height += 15;
    }

    // Add height if there are multiple authors
    if (book.volumeInfo.authors.length > 1) {
      height += 15 * (book.volumeInfo.authors.length - 1);
    }

    // Add height based on page count
    if (book.volumeInfo.pageCount > 500) {
      height += 10;
    }

    return height;
  }

  BookModel _convertToBookModel(BookVolume bookVolume) {
    return BookModel(
      kind: bookVolume.kind,
      id: bookVolume.id,
      etag: bookVolume.etag,
      selfLink: bookVolume.selfLink,
      volumeInfo: bookVolume.volumeInfo,
      saleInfo: bookVolume.saleInfo,
      accessInfo: bookVolume.accessInfo,
      searchInfo: bookVolume.searchInfo,
    );
  }
}