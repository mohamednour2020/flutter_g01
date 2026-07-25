class PopularResponseModel {
  PopularResponseModel({
      this.adult, 
      this.gender, 
      this.id, 
      this.knownForDepartment, 
      this.name, 
      this.originalName, 
      this.popularity, 
      this.profilePath, 
      this.knownFor,});

  PopularResponseModel.fromJson(dynamic json) {
    adult = json['adult'];
    gender = json['gender'];
    id = json['id'];
    knownForDepartment = json['known_for_department'];
    name = json['name'];
    originalName = json['original_name'];
    popularity = json['popularity'];
    profilePath = json['profile_path'];
    if (json['known_for'] != null) {
      knownFor = [];
      json['known_for'].forEach((v) {
        knownFor?.add(KnownFor.fromJson(v));
      });
    }
  }
  bool? adult;
  num? gender;
  num? id;
  String? knownForDepartment;
  String? name;
  String? originalName;
  num? popularity;
  String? profilePath;
  List<KnownFor>? knownFor;
PopularResponseModel copyWith({  bool? adult,
  num? gender,
  num? id,
  String? knownForDepartment,
  String? name,
  String? originalName,
  num? popularity,
  String? profilePath,
  List<KnownFor>? knownFor,
}) => PopularResponseModel(  adult: adult ?? this.adult,
  gender: gender ?? this.gender,
  id: id ?? this.id,
  knownForDepartment: knownForDepartment ?? this.knownForDepartment,
  name: name ?? this.name,
  originalName: originalName ?? this.originalName,
  popularity: popularity ?? this.popularity,
  profilePath: profilePath ?? this.profilePath,
  knownFor: knownFor ?? this.knownFor,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['adult'] = adult;
    map['gender'] = gender;
    map['id'] = id;
    map['known_for_department'] = knownForDepartment;
    map['name'] = name;
    map['original_name'] = originalName;
    map['popularity'] = popularity;
    map['profile_path'] = profilePath;
    if (knownFor != null) {
      map['known_for'] = knownFor?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class KnownFor {
  KnownFor({
      this.adult, 
      this.backdropPath, 
      this.id, 
      this.name, 
      this.originalName, 
      this.overview, 
      this.posterPath, 
      this.mediaType, 
      this.originalLanguage, 
      this.genreIds, 
      this.popularity, 
      this.firstAirDate, 
      this.softcore, 
      this.voteAverage, 
      this.voteCount, 
      this.originCountry,});

  KnownFor.fromJson(dynamic json) {
    adult = json['adult'];
    backdropPath = json['backdrop_path'];
    id = json['id'];
    name = json['name'];
    originalName = json['original_name'];
    overview = json['overview'];
    posterPath = json['poster_path'];
    mediaType = json['media_type'];
    originalLanguage = json['original_language'];
    genreIds = json['genre_ids'] != null ? json['genre_ids'].cast<num>() : [];
    popularity = json['popularity'];
    firstAirDate = json['first_air_date'];
    softcore = json['softcore'];
    voteAverage = json['vote_average'];
    voteCount = json['vote_count'];
    originCountry = json['origin_country'] != null ? json['origin_country'].cast<String>() : [];
  }
  bool? adult;
  String? backdropPath;
  num? id;
  String? name;
  String? originalName;
  String? overview;
  String? posterPath;
  String? mediaType;
  String? originalLanguage;
  List<num>? genreIds;
  num? popularity;
  String? firstAirDate;
  bool? softcore;
  num? voteAverage;
  num? voteCount;
  List<String>? originCountry;
KnownFor copyWith({  bool? adult,
  String? backdropPath,
  num? id,
  String? name,
  String? originalName,
  String? overview,
  String? posterPath,
  String? mediaType,
  String? originalLanguage,
  List<num>? genreIds,
  num? popularity,
  String? firstAirDate,
  bool? softcore,
  num? voteAverage,
  num? voteCount,
  List<String>? originCountry,
}) => KnownFor(  adult: adult ?? this.adult,
  backdropPath: backdropPath ?? this.backdropPath,
  id: id ?? this.id,
  name: name ?? this.name,
  originalName: originalName ?? this.originalName,
  overview: overview ?? this.overview,
  posterPath: posterPath ?? this.posterPath,
  mediaType: mediaType ?? this.mediaType,
  originalLanguage: originalLanguage ?? this.originalLanguage,
  genreIds: genreIds ?? this.genreIds,
  popularity: popularity ?? this.popularity,
  firstAirDate: firstAirDate ?? this.firstAirDate,
  softcore: softcore ?? this.softcore,
  voteAverage: voteAverage ?? this.voteAverage,
  voteCount: voteCount ?? this.voteCount,
  originCountry: originCountry ?? this.originCountry,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['adult'] = adult;
    map['backdrop_path'] = backdropPath;
    map['id'] = id;
    map['name'] = name;
    map['original_name'] = originalName;
    map['overview'] = overview;
    map['poster_path'] = posterPath;
    map['media_type'] = mediaType;
    map['original_language'] = originalLanguage;
    map['genre_ids'] = genreIds;
    map['popularity'] = popularity;
    map['first_air_date'] = firstAirDate;
    map['softcore'] = softcore;
    map['vote_average'] = voteAverage;
    map['vote_count'] = voteCount;
    map['origin_country'] = originCountry;
    return map;
  }

}