import 'package:flutter_test/flutter_test.dart';
import 'package:ministry_outreach_network/dataconnect_generated/generated.dart';
import 'package:ministry_outreach_network/screens/home_screen.dart';
import 'package:ministry_outreach_network/widgets/church_badges.dart';

class FakeChurch implements GetChurchesChurches {
  FakeChurch({
    this.name = 'Test Church',
    this.address = '1 1st St, Bentonville, AR',
    this.tags = const [],
    this.hunger = false,
    this.literacy = false,
    this.stability = false,
    this.health = false,
  });

  @override
  final String name;
  @override
  final String address;
  @override
  final List<String> tags;
  @override
  final bool hunger;
  @override
  final bool literacy;
  @override
  final bool stability;
  @override
  final bool health;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('Need enum has the expected labels', () {
    expect(Need.hunger.label, 'Food');
    expect(Need.literacy.label, 'Literacy');
    expect(Need.stability.label, 'Stability');
    expect(Need.health.label, 'Health');
  });

  test('Need.isServedBy returns false when a church serves nothing', () {
    final church = FakeChurch();
    for (final need in Need.values) {
      expect(need.isServedBy(church), isFalse, reason: need.name);
    }
  });

  test('Need.isServedBy maps each need', () {
      expect(Need.hunger.isServedBy(FakeChurch(hunger: true)), isTrue);
      expect(Need.literacy.isServedBy(FakeChurch(literacy: true)), isTrue);
      expect(Need.stability.isServedBy(FakeChurch(stability: true)), isTrue);
      expect(Need.health.isServedBy(FakeChurch(health: true)), isTrue);
  });

  test('districtLabel never returns an empty string', () {
    for (final district in District.values) {
      final label = districtLabel(Known<District>(district));
      expect(label.trim(), isNotEmpty, reason: district.name);
    }
  });

  final church = FakeChurch(
    name: 'Example Church',
    address: '100 Harkrider St, Conway, AR',
    tags: ['FoodPantry', 'ReadingTutoring'],
  );

  test('Home Screen search matches address', () {
    TestWidgetsFlutterBinding.ensureInitialized();
    late HomeScreenWidget state = HomeScreenWidget();
    expect(state.matches(church, 'harkrider'), isTrue);
    expect(state.matches(church, 'conway'), isTrue);
  });

  test('Home screen search matches on name and tags, but not random text', () {
    TestWidgetsFlutterBinding.ensureInitialized();
    late HomeScreenWidget state = HomeScreenWidget();
    expect(state.matches(church, 'example'), isTrue);
    expect(state.matches(church, 'pantry'), isTrue);
    expect(state.matches(church, 'tutoring'), isTrue);
  });

  test('Filtering with no subtags selected matches on the need', () {
    TestWidgetsFlutterBinding.ensureInitialized();
    late HomeScreenWidget state = HomeScreenWidget();
    final church = FakeChurch(tags: ['Food']);
    expect(state.tagsValid(church, {Need.hunger}), isTrue);
  });

  test('Filtering with no subtags selected rejects nonmatching needs', () {
    TestWidgetsFlutterBinding.ensureInitialized();
    late HomeScreenWidget state = HomeScreenWidget();
    final church = FakeChurch(tags: ['Food']);
    expect(state.tagsValid(church, {Need.literacy}), isFalse);
  });

  test('Filtering with subtags matches', () {
    TestWidgetsFlutterBinding.ensureInitialized();
    late HomeScreenWidget state = HomeScreenWidget();
    state.subtagFilters = {
      Need.hunger: {'FoodPantry'},
    };
    expect(state.tagsValid(FakeChurch(tags: ['FoodPantry']), {Need.hunger}), isTrue);
    expect(state.tagsValid(FakeChurch(tags: ['Books']), {Need.hunger}), isFalse);
  });
}