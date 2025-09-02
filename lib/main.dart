import 'package:Bookly/Features/Home/data/repos/HomeRepImpel.dart';
import 'package:Bookly/Features/Home/manger/cubit/FeaturedBooks/featured_books_cubit.dart';
import 'package:Bookly/Features/Home/manger/cubit/NewsBook/news_book_cubit.dart';
import 'package:Bookly/constant.dart';
import 'package:Bookly/core/ultis/app_router.dart';
import 'package:Bookly/core/ultis/service_Locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import 'Features/Splash/presentation/view/SplashView.dart';

void main() {
  setupServiceLocator();
  runApp(const Bookly_App());
}

class Bookly_App extends StatelessWidget {
  const Bookly_App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              FeaturedBooksCubit(getit.get<HomeRepImpl>())
                ..fetchFeaturedBooks(),
        ),
        BlocProvider(
          create: (context) => NewsBookCubit(getit.get<HomeRepImpl>())
            ..fetchNewsBooks(),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: KPrimaryColor,
          textTheme: GoogleFonts.montserratTextTheme(
            ThemeData.dark().textTheme,
          ),
        ),
      ),
    );
  }
}
