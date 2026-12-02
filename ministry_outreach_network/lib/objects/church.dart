class Church {
  final int id;
  final String name;
  final String address;
  final bool hunger;
  final bool literacy;
  final bool stability;
  final bool health;
  final String worshiptime;
  final List<String> tags;
  final String district;

  Church({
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
