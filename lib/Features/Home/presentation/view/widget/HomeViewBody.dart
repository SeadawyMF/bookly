
import 'package:Bookly/Features/Home/presentation/view/widget/BestSellerListView.dart';
import 'package:Bookly/Features/Home/presentation/view/widget/Custom_app_bar.dart';
import 'package:Bookly/Features/Home/presentation/view/widget/FeatureBooksList.dart';
import 'package:Bookly/core/ultis/Style.dart';
import 'package:flutter/material.dart';


class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child:Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:  [
              CustomerAppbar(),
              FeatureBooksList(),
              SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                    "Best Seller",
                    style: Styles.textStyle20
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: BestSellerListView(),
              )
                ]
            ,
          )
        ),
      ]
    );

}
}







