part of 'generated.dart';

class GetChurchesVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetChurchesVariablesBuilder(this._dataConnect, );
  Deserializer<GetChurchesData> dataDeserializer = (dynamic json)  => GetChurchesData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetChurchesData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetChurchesData, void> ref() {
    
    return _dataConnect.query("GetChurches", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class GetChurchesChurches {
  final int id;
  final String name;
  final String address;
  final bool hunger;
  final bool literacy;
  final bool stability;
  final bool health;
  final String worshiptime;
  final List<String> tags;
  final EnumValue<District> district;
  GetChurchesChurches.fromJson(dynamic json):
  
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
        .toList(),
  district = districtDeserializer(json['district']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChurchesChurches otherTyped = other as GetChurchesChurches;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    address == otherTyped.address && 
    hunger == otherTyped.hunger && 
    literacy == otherTyped.literacy && 
    stability == otherTyped.stability && 
    health == otherTyped.health && 
    worshiptime == otherTyped.worshiptime && 
    tags == otherTyped.tags && 
    district == otherTyped.district;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, address.hashCode, hunger.hashCode, literacy.hashCode, stability.hashCode, health.hashCode, worshiptime.hashCode, tags.hashCode, district.hashCode]);
  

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
    json['district'] = 
    districtSerializer(district)
    ;
    return json;
  }

  GetChurchesChurches({
    required this.id,
    required this.name,
    required this.address,
    required this.hunger,
    required this.literacy,
    required this.stability,
    required this.health,
    required this.worshiptime,
    required this.tags,
    required this.district,
  });
}

@immutable
class GetChurchesData {
  final List<GetChurchesChurches> churches;
  GetChurchesData.fromJson(dynamic json):
  
  churches = (json['churches'] as List<dynamic>)
        .map((e) => GetChurchesChurches.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChurchesData otherTyped = other as GetChurchesData;
    return churches == otherTyped.churches;
    
  }
  @override
  int get hashCode => churches.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['churches'] = churches.map((e) => e.toJson()).toList();
    return json;
  }

  GetChurchesData({
    required this.churches,
  });
}

