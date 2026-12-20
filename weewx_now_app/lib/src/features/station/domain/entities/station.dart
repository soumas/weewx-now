class Station {
  const Station({required this.name, required this.location});
  final String name;
  final String location;

  Station copyWith({String? name, String? location}) {
    return Station(name: name ?? this.name, location: location ?? this.location);
  }
}
