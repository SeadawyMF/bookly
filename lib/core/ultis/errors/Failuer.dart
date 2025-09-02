import 'package:dio/dio.dart';

abstract class Failure {
  final String errMessage;

  const Failure(this.errMessage);
}

class ServerFailure extends Failure {
  ServerFailure(super.errMessage);

  factory ServerFailure.fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure('Connection Timeout With Api Server');
      case DioExceptionType.sendTimeout:
        return ServerFailure('Send Timeout With Api Server');
      case DioExceptionType.receiveTimeout:
        return ServerFailure('Receive Timeout With Api Server');
      case DioExceptionType.badCertificate:
        return ServerFailure('Bad Certificate With Api Server');
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          dioError.response?.statusCode,
          dioError.response?.statusMessage,
        );
      case DioExceptionType.cancel:
        return ServerFailure('Request To Api Server Was Cancelled');
      case DioExceptionType.connectionError:
        return ServerFailure('ConnectionError With Api Server');
      case DioExceptionType.unknown:
        return ServerFailure('Unknown With Api Server');
      default:
          return ServerFailure('Opps There was an Error');
    }
  }

  factory ServerFailure.fromResponse(int? statusCode, String? message) {
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServerFailure(message ?? 'Bad Request');
    } else if (statusCode == 404) {
      return ServerFailure(message ?? 'Not Found');
    } else if (statusCode == 500) {
      return ServerFailure(message ?? 'Internal Server Error');
    } else {
      return ServerFailure(message ?? 'Opps There was an Error');
    }
  }
}
