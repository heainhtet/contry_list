class CountryDetailModel {
    CountryDetailModel({
        required this.flags,
        required this.name,
        required this.capital,
        required this.region,
        required this.subregion,
        required this.population,
    });

    final Flags? flags;
    final Name? name;
    final List<String> capital;
    final String? region;
    final String? subregion;
    final num? population;

    factory CountryDetailModel.fromJson(Map<String, dynamic> json){ 
        return CountryDetailModel(
            flags: json["flags"] == null ? null : Flags.fromJson(json["flags"]),
            name: json["name"] == null ? null : Name.fromJson(json["name"]),
            capital: json["capital"] == null ? [] : List<String>.from(json["capital"]!.map((x) => x)),
            region: json["region"],
            subregion: json["subregion"],
            population: json["population"],
        );
    }

}

class Flags {
    Flags({
        required this.png,
        required this.svg,
        required this.alt,
    });

    final String? png;
    final String? svg;
    final String? alt;

    factory Flags.fromJson(Map<String, dynamic> json){ 
        return Flags(
            png: json["png"],
            svg: json["svg"],
            alt: json["alt"],
        );
    }

}

class Name {
    Name({
        required this.common,
        required this.official,
        required this.nativeName,
    });

    final String? common;
    final String? official;
    final NativeName? nativeName;

    factory Name.fromJson(Map<String, dynamic> json){ 
        return Name(
            common: json["common"],
            official: json["official"],
            nativeName: json["nativeName"] == null ? null : NativeName.fromJson(json["nativeName"]),
        );
    }

}

class NativeName {
    NativeName({
        required this.mya,
    });

    final Mya? mya;

    factory NativeName.fromJson(Map<String, dynamic> json){ 
        return NativeName(
            mya: json["mya"] == null ? null : Mya.fromJson(json["mya"]),
        );
    }

}

class Mya {
    Mya({
        required this.official,
        required this.common,
    });

    final String? official;
    final String? common;

    factory Mya.fromJson(Map<String, dynamic> json){ 
        return Mya(
            official: json["official"],
            common: json["common"],
        );
    }

}
