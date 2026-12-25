

class LocationModel {
  final String name;
  final String country;
  final double latitude;
  final double  longitude;
  LocationModel({
    required this.name,
    required this.country,
    required this.latitude,
    required this.longitude,
  });
  factory LocationModel.fromJson(Map <String,dynamic> json) {
    final name=json["name"] as String;
    final country=json ["country"]as String;
    
    final latitude=(json["latitude"]as num).toDouble();
    final longitude=(json["longitude"]as num).toDouble();
    return LocationModel(name: name, country: country, latitude: latitude, longitude: longitude);
  }
  
}