import 'package:countries_list/data/model/coutry_list_model.dart';

sealed class CountryListState {}

class CountryListLoading extends CountryListState {}

class CountryListSuccess extends CountryListState {
  final List<CountryListModel> countryList;

  CountryListSuccess({required this.countryList});
}

class CountryListFailed extends CountryListState {
  final String errorMessage;

  CountryListFailed({required this.errorMessage});
}
