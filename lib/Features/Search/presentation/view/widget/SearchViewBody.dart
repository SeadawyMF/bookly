import 'package:Bookly/Features/Search/data/rep/SearchRep.dart';
import 'package:Bookly/Features/Search/manger/cubit/search_cubit.dart';
import 'package:Bookly/Features/Search/presentation/view/widget/CustomerSearchTextFile.dart';
import 'package:Bookly/Features/Search/presentation/view/widget/SearchResultListView.dart';
import 'package:Bookly/core/ultis/Style.dart';
import 'package:Bookly/core/ultis/service_Locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchCubit(
        searchRepository: getit<SearchRepository>(),
      ),
      child: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomerSearchTextFile(
                        onSubmitted: (query) {
                          if (query.isNotEmpty) {
                            context.read<SearchCubit>().fetchSearchBooks(query: query);
                          }
                        },
                      ),
                      const SizedBox(height: 16),
                      const Text('Search Result', style: Styles.textStyle18),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
              // رسائل حالة البحث
              if (state is SearchLoading)
                const SliverToBoxAdapter(
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (state is SearchFailure)
                SliverToBoxAdapter(
                  child: Center(child: Text(state.errMessage)),
                )
              else if (state is SearchSuccess)
                SliverToBoxAdapter(
                  child: SearchResultListView(books: state.books),
                )
              else
                const SliverToBoxAdapter(
                  child: Center(child: Text('ابحث عن كتابك المفضل')),
                ),
            ],
          );
        },
      ),
    );
  }
}