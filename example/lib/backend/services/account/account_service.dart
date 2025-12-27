import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'account_service.g.dart';

@lazySingleton
@RestApi(baseUrl: "http://dev.sugamobile.com:26124")
abstract class AccountService {
  // Retrofit sẽ generate _AccountService
  factory AccountService(Dio dio) = _AccountService;

  @POST("/otp/mail")
  Future<bool> sendOtp(@Body() Map<String, dynamic> map);
}
