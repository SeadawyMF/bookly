
import 'package:Bookly/core/ultis/app_router.dart';
import 'package:Bookly/core/ultis/assets.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class CustomerAppbar extends StatelessWidget {
  const CustomerAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24,vertical:50),
          child: Row(
              children: [
                Image.asset(AssetsData.Logo
                  ,height: 40,
                ),
                const Spacer()
                ,IconButton(onPressed: (){
                  GoRouter.of(context).push(AppRouter.KSearchView);
                },
                    icon: const Icon(
                      FontAwesomeIcons.magnifyingGlass,
                      size: 24,
                    )),
              ]
          ),
        )
      ],
    );
  }
}