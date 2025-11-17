import 'package:countries_list/data/service/country_service.dart';
import 'package:countries_list/state/country_detail_state/country_detail_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
final countryDetailProvier =  NotifierProvider.autoDispose<CountryDetailNotifier, CountryDetailState>( 
        CountryDetailNotifier.new,
      );
class CountryDetailNotifier extends Notifier<CountryDetailState> {
  final _countryService = CountryListService();
  @override
  CountryDetailState build() {
    return CountryDetailLoading();
  }

  void getCountry(String name) async {
    try {
      state = CountryDetailLoading();
      final countryDetailModel = await _countryService.getCountry(name);
      state = CountryDetailSuccess(countryDetailModel: countryDetailModel);
    } catch (e) {
      state = CountryDetailFailed(errorMessage: e.toString());
    }
  }
}
