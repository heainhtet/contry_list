import 'package:countries_list/data/model/coutry_list_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CountryListView extends StatelessWidget {
  const CountryListView({super.key, required this.countryList});
  final List<CountryListModel> countryList;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: countryList.length,
      itemBuilder: (BuildContext context, int index) {
        final CountryListModel countryModel = countryList[index];
        return GestureDetector(
          onTap: () {
            kIsWeb
                ? context.go("/name/${countryModel.name?.common}")
                : context.push("/name/${countryModel.name?.common}");
          },
          child: Container(
            padding: EdgeInsets.all(8),
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.grey,
            ),
            child: Row(
              spacing: 8,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),

                  child: Image.network(
                    countryModel.flags?.png ??
                        'https://via.placeholder.com/100x60.png?text=No+Flag',
                    height: 50,
                    width: 70,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        // maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        "Official name: ${countryModel.name?.official}",
                      ),
                      Text(
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        "Common name: ${countryModel.name?.common}",
                      ),
                      Text("${countryModel.region}"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
        // Column(children: [Text("${countryModel.name?.common}")]);
      },
    );
  }
}
