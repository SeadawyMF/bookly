import 'package:Bookly/Features/Home/data/models/home_models.dart';
import 'package:Bookly/Features/Home/manger/cubit/NewsBook/news_book_cubit.dart';
import 'package:Bookly/Features/Home/presentation/view/widget/BestSellerViewItem.dart';
import 'package:Bookly/core/widget/Custom_Circular.dart';
import 'package:Bookly/core/widget/Custom_error.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BestSellerListView extends StatelessWidget {
   BestSellerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewsBookCubit, NewsBookState>(
      builder: (context, state) {
        if (state is NewsBookSuccess) {
          return ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemCount: state.books.length,
            itemBuilder: (BuildContext context, int index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: BookListViewItem(
                 ModelBook:state.books[index],
                ),
              );
            },
          );
        } else if (state is NewsBookFailure) {
          return CustomError(errorMassage: state.errMessage);
        } else {
          return CustomCircular();
        }
      },
    );
  }
}
