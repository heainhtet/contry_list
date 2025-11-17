import 'package:countries_list/state/country_list_satate/country_list_notifier.dart';
import 'package:countries_list/ui/widget/country_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/model/coutry_list_model.dart';
import '../../state/country_list_satate/country_list_state.dart';
import '../widget/error_widgets.dart';

class Home extends ConsumerStatefulWidget {
  const Home({super.key});

  @override
  ConsumerState<Home> createState() => _HomeState();
}

class _HomeState extends ConsumerState<Home> {
  final countryNotifierProvider =
      NotifierProvider<CountryListNotifier, CountryListState>(() {
      
        return CountryListNotifier();
      });

  late CountryListNotifier? countryListNotifier;
 
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timestamp) {
      countryListNotifier?.getCountryList();
    });
  }

  @override
  Widget build(BuildContext context) {
    countryListNotifier = ref.read(countryNotifierProvider.notifier);
    final countryListState = ref.watch(countryNotifierProvider);
    return Scaffold(
      appBar: AppBar(title: Text("COUNTRY LIST"), centerTitle: true),
      body: switch (countryListState) {
        CountryListLoading() => Center(child: CircularProgressIndicator()),
        CountryListSuccess(countryList: List<CountryListModel> countryList) =>
          CountryListView(countryList: countryList),
        CountryListFailed(errorMessage: String error) => ErrorWidgets(
          errorMessage: error,
          tryAgain: () {

            countryListNotifier?.getCountryList();
          },
        ),
      },
    );
  }
}
