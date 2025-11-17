import 'package:countries_list/const/api_const.dart';
import 'package:countries_list/data/model/country_detail_model.dart';
import 'package:countries_list/data/model/coutry_list_model.dart';
import 'package:dio/dio.dart';

class CountryListService {
  final Dio dio = Dio();
  Future<List<CountryListModel>> getCountries() async {
    Uri uri = Uri.parse('${ApiConst.baseUrl}${ApiConst.all}');
    final response = await dio.getUri(uri);
    return (response.data as List).map((data) {
      return CountryListModel.fromJson(data);
    }).toList();
  }

  Future<CountryDetailModel> getCountry(String name) async {
    Uri uri = Uri.parse(
      '${ApiConst.baseUrl}${ApiConst.detail}/$name?fullText=true&fields=name,capital,flags,region,subregion,population',
    );
    final response = await dio.getUri(uri);
    ;
    final detailList = (response.data as List)
        .map((data) => CountryDetailModel.fromJson(data))
        .toList();
    return detailList[0];
  }
}
