import 'package:Bookly/Features/Home/manger/cubit/SimailerBooks/similar_books_cubit.dart';
import 'package:Bookly/Features/Home/presentation/view/widget/Custom_List_view.dart';
import 'package:Bookly/core/widget/Custom_Circular.dart';
import 'package:Bookly/core/widget/Custom_error.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SimilarBookListView extends StatelessWidget {
  const SimilarBookListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SimilarBooksCubit, SimilarBooksState>(
      builder: (context, state) {
        if (state is SimilarBookSuccess) {
          if (state.books.isEmpty) {
            return const SizedBox(
              height: 150,
              child: Center(child: Text('No similar books found')),
            );
          }

          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.15,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: state.books.length,
              itemBuilder: (BuildContext context, int index) {
                // Check if this book has an image
                final imageUrl = state.books[index].volumeInfo.imageLinks.thumbnail ?? '';
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: CustomBookImage(
                    imageUrl: imageUrl,
                  ),
                );
              },
            ),
          );
        } else if (state is SimilarBookFailure) {
          return CustomError(errorMassage:  state.errMessage);
        } else if (state is SimilarBookLoading) {
          return const CustomCircular();
        } else {
          return const SizedBox(
            height: 150,
            child: Center(child: CircularProgressIndicator()),
          );
        }
      },
    );
  }
}
