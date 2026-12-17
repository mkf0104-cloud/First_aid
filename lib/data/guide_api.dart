import 'package:dio/dio.dart';

class GuideApi {
  static const _url =
      'https://raw.githubusercontent.com/mkf0104-cloud/First_aid/main/assets/data/guide.json';

  final _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 8),
    receiveTimeout: const Duration(seconds: 8),
  ));

  Future<String> fetchGuide() async {
    final response = await _dio.get<String>(
      _url,
      options: Options(responseType: ResponseType.plain),
    );
    return response.data!;
  }
}
