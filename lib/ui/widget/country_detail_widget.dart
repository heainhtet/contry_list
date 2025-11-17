import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../data/model/country_detail_model.dart';

class CountryDetailWidget extends StatelessWidget {
  const CountryDetailWidget({super.key, required this.model});
  final CountryDetailModel model;
  @override
  Widget build(BuildContext context) {
    final String? flagLink = model.flags?.png;
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      padding: kIsWeb ?  EdgeInsets.symmetric(vertical: 8.0, horizontal: 340):EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(4),

            child: Image.network(
              flagLink ?? 'https://via.placeholder.com/100x60.png?text=No+Flag',
              height: kIsWeb ? MediaQuery.of(context).size.height * 0.4 :  MediaQuery.of(context).size.height * 0.25,
              width:kIsWeb ?  MediaQuery.of(context).size.width * 0.4 :  MediaQuery.of(context).size.width,
              fit: BoxFit.fill,
            ),
          ),
          ListTile(
            title: Text(
              "Common Name : ",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            trailing: Text(
              "${model.name?.common ?? ""} ",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            title: Text(
              "Official Name : ",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            trailing: Text(
              "${model.name?.official ?? ""} ",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            title: Text(
              "Population : ",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            trailing: Text(
              "${model.population ?? "Unknown"}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            title: Text(
              "Region : ",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            trailing: Text(
              model.region ?? "Unknown",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
           ListTile(
            title: Text(
              "Sub-Region : ",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            trailing: Text(
              model.subregion ?? "Unknown",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            title: Text(
              "Capital : ",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            trailing: Text(
              model.capital.join(","),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
