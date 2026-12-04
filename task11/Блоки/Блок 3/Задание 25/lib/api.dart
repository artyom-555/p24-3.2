import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
part 'api.g.dart';

@RestApi(baseUrl: 'https://example.com/api')
abstract class Api {
  factory Api(Dio dio, {String baseUrl}) = _Api;
  @GET('/users')
  Future<List<dynamic>> users();
}
