import 'package:Bookly/Features/Home/data/models/home_models.dart';
import 'package:Bookly/Features/Home/data/repos/HomeRepImpel.dart';
import 'package:Bookly/Features/Home/manger/cubit/SimailerBooks/similar_books_cubit.dart';
import 'package:Bookly/Features/Home/presentation/view/BookdetalisView.dart';
import 'package:Bookly/Features/Home/presentation/view/HomeView.dart';
import 'package:Bookly/Features/Search/presentation/view/Search_view.dart';
import 'package:Bookly/Features/Splash/presentation/view/SplashView.dart';
import 'package:Bookly/core/ultis/service_Locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static final KHomeView = '/homeView';
  static final KBookDetailsView = '/Bookdetalisview';
  static final KSearchView = '/SearchView';
  static GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const SplashView();
        },
      ),
      GoRoute(
        path: KHomeView,
        builder: (BuildContext context, GoRouterState state) {
          return const Homeview();
        },
      ),
      GoRoute(
        path: KBookDetailsView,
        builder: (BuildContext context, GoRouterState state) {
          return BlocProvider(
            create: (context) => SimilarBooksCubit(getit.get<HomeRepImpl>()),
            child: Bookdetalisview(
              bookModel: state.extra as BookModel,
            ),
          );
        },
      ),
      GoRoute(
        path: KSearchView,
        builder: (BuildContext context, GoRouterState state) {
          return const SearchView();
        },
      ),
    ],
  );
}
