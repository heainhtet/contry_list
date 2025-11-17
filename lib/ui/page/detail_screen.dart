import 'package:countries_list/data/model/country_detail_model.dart';
import 'package:countries_list/state/country_detail_state/country_detail_notifier.dart';
import 'package:countries_list/state/country_detail_state/country_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../widget/country_detail_widget.dart';
import '../widget/error_widgets.dart';

class CountryDetailScreen extends ConsumerStatefulWidget {
  const CountryDetailScreen({super.key, required this.name});
  final String name;

  @override
  ConsumerState<CountryDetailScreen> createState() =>
      _CountryDetailScreenState();
}

class _CountryDetailScreenState extends ConsumerState<CountryDetailScreen> {
  @override
  void initState() {
    super.initState();
    _getDetail();
  }

  @override
  void didUpdateWidget(covariant CountryDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    _getDetail();
  }

  void _getDetail() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref
          .read(countryDetailProvier.notifier)
          .getCountry(widget.name.toLowerCase());
    });
  }

  @override
  Widget build(BuildContext context) {
    final countryDetailState = ref.watch(countryDetailProvier);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          widget.name,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: switch (countryDetailState) {
        CountryDetailLoading() => const Center(
          child: CircularProgressIndicator(),
        ),
        CountryDetailSuccess(countryDetailModel: CountryDetailModel model) =>
          CountryDetailWidget(model: model),
        CountryDetailFailed(errorMessage: String errorMessage) => ErrorWidgets(
          errorMessage: errorMessage,
          tryAgain: () {},
        ),
      },
    );
  }
}
