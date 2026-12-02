part of 'generated.dart';

class GetChurchesWithTagsVariablesBuilder {
  List<String> tags;

  final FirebaseDataConnect _dataConnect;
  GetChurchesWithTagsVariablesBuilder(this._dataConnect, {required  this.tags,});
  Deserializer<GetChurchesWithTagsData> dataDeserializer = (dynamic json)  => GetChurchesWithTagsData.fromJson(jsonDecode(json));
  Serializer<GetChurchesWithTagsVariables> varsSerializer = (GetChurchesWithTagsVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetChurchesWithTagsData, GetChurchesWithTagsVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetChurchesWithTagsData, GetChurchesWithTagsVariables> ref() {
    GetChurchesWithTagsVariables vars= GetChurchesWithTagsVariables(tags: tags,);
    return _dataConnect.query("GetChurchesWithTags", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetChurchesWithTagsChurches {
  final int id;
  final String name;
  final String address;
  final bool hunger;
  final bool literacy;
  final bool stability;
  final bool health;
  final String worshiptime;
  final List<String> tags;
  GetChurchesWithTagsChurches.fromJson(dynamic json):
  
  id = nativeFromJson<int>(json['id']),
  name = nativeFromJson<String>(json['name']),
  address = nativeFromJson<String>(json['address']),
  hunger = nativeFromJson<bool>(json['hunger']),
  literacy = nativeFromJson<bool>(json['literacy']),
  stability = nativeFromJson<bool>(json['stability']),
  health = nativeFromJson<bool>(json['health']),
  worshiptime = nativeFromJson<String>(json['worshiptime']),
  tags = (json['tags'] as List<dynamic>)
        .map((e) => nativeFromJson<String>(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChurchesWithTagsChurches otherTyped = other as GetChurchesWithTagsChurches;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    address == otherTyped.address && 
    hunger == otherTyped.hunger && 
    literacy == otherTyped.literacy && 
    stability == otherTyped.stability && 
    health == otherTyped.health && 
    worshiptime == otherTyped.worshiptime && 
    tags == otherTyped.tags;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, address.hashCode, hunger.hashCode, literacy.hashCode, stability.hashCode, health.hashCode, worshiptime.hashCode, tags.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<int>(id);
    json['name'] = nativeToJson<String>(name);
    json['address'] = nativeToJson<String>(address);
    json['hunger'] = nativeToJson<bool>(hunger);
    json['literacy'] = nativeToJson<bool>(literacy);
    json['stability'] = nativeToJson<bool>(stability);
    json['health'] = nativeToJson<bool>(health);
    json['worshiptime'] = nativeToJson<String>(worshiptime);
    json['tags'] = tags.map((e) => nativeToJson<String>(e)).toList();
    return json;
  }

  GetChurchesWithTagsChurches({
    required this.id,
    required this.name,
    required this.address,
    required this.hunger,
    required this.literacy,
    required this.stability,
    required this.health,
    required this.worshiptime,
    required this.tags,
  });
}

@immutable
class GetChurchesWithTagsData {
  final List<GetChurchesWithTagsChurches> churches;
  GetChurchesWithTagsData.fromJson(dynamic json):
  
  churches = (json['churches'] as List<dynamic>)
        .map((e) => GetChurchesWithTagsChurches.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChurchesWithTagsData otherTyped = other as GetChurchesWithTagsData;
    return churches == otherTyped.churches;
    
  }
  @override
  int get hashCode => churches.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['churches'] = churches.map((e) => e.toJson()).toList();
    return json;
  }

  GetChurchesWithTagsData({
    required this.churches,
  });
}

@immutable
class GetChurchesWithTagsVariables {
  final List<String> tags;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetChurchesWithTagsVariables.fromJson(Map<String, dynamic> json):
  
  tags = (json['tags'] as List<dynamic>)
        .map((e) => nativeFromJson<String>(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChurchesWithTagsVariables otherTyped = other as GetChurchesWithTagsVariables;
    return tags == otherTyped.tags;
    
  }
  @override
  int get hashCode => tags.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['tags'] = tags.map((e) => nativeToJson<String>(e)).toList();
    return json;
  }

  GetChurchesWithTagsVariables({
    required this.tags,
  });
}

