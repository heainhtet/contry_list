import 'package:countries_list/data/model/coutry_list_model.dart';
import 'package:countries_list/data/service/country_service.dart';
import 'package:countries_list/state/country_list_satate/country_list_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CountryListNotifier extends Notifier<CountryListState> {
  final CountryListService _countryListService = CountryListService();
  @override 
  CountryListState build() {
    return CountryListLoading();
  }

  void getCountryList() async { 
    try {
      state = CountryListLoading();
      final List<CountryListModel> countryList = await _countryListService
          .getCountries();
      state = CountryListSuccess(countryList: countryList);
    } catch (e) {
      state = CountryListFailed(errorMessage: e.toString());
    }
  }
}
