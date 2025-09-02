import 'package:Bookly/Features/Search/presentation/view/widget/SearchViewBody.dart';
import 'package:flutter/material.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: SearchViewBody(),
      ),
    );
  }
}
