import 'package:dio/dio.dart';
import 'package:mt6_test1/Potter_model.dart';
class ApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: ''));


  Future<List<PotterModel>> getHogwards() async {
    final Response response = await _dio.get(
      'https://potterapi.onrender.com/en/characters',
    );
    List<PotterModel>list = [];
    response.data.forEach((query) {
      list.add(PotterModel.fromJson(query));
    });
    return list;
  }


}