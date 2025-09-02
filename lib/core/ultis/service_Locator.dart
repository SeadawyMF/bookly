import 'package:Bookly/Features/Home/data/repos/HomeRepImpel.dart';
import 'package:Bookly/Features/Search/data/rep/SearchRep.dart';
import 'package:Bookly/Features/Search/data/rep/SearchRepIme.dart';
import 'package:Bookly/core/ultis/Api_Service.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getit = GetIt.instance;

void setupServiceLocator() {
  getit.registerSingleton<ApiService>(ApiService(Dio()));
  getit.registerSingleton<HomeRepImpl>(HomeRepImpl(
      getit.get<ApiService>()
  )
  );

  //تسجيل مستودع البحث
  getit.registerSingleton<SearchRepository>(
    SearchRepositoryImplementation(Dio())
  );
}
