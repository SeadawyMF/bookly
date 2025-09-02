import 'package:Bookly/Features/Home/data/models/home_models.dart';
import 'package:Bookly/Features/Home/manger/cubit/SimailerBooks/similar_books_cubit.dart';
import 'package:Bookly/Features/Home/presentation/view/widget/Bookdetalisviewbody.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Bookdetalisview extends StatefulWidget {
  const Bookdetalisview({super.key, required this.bookModel});
   final BookModel bookModel;
  @override
  State<Bookdetalisview> createState() => _BookdetalisviewState();
}

class _BookdetalisviewState extends State<Bookdetalisview> {
  @override
  void initState() {
    BlocProvider.of<SimilarBooksCubit>(context).fetchSimilarBooks(
      category: widget.bookModel.volumeInfo.categories[0],
    );
    super.initState();
  }
  Widget build(BuildContext context) {
    return Scaffold(
      body : SafeArea(
          child: BookdetailsViewBody(
            bookModel: widget.bookModel,
          )),
    );
  }
}
