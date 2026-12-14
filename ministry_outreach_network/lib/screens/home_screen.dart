import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:ministry_outreach_network/dataconnect_generated/generated.dart';
import 'package:ministry_outreach_network/screens/church_screen.dart';
import 'package:ministry_outreach_network/screens/tag_screen.dart';
import 'package:ministry_outreach_network/theme/app_theme.dart';
import 'package:ministry_outreach_network/widgets/church_card.dart';
import 'package:ministry_outreach_network/widgets/church_badges.dart';
import 'package:ministry_outreach_network/widgets/state_views.dart';

class HomeScreen extends StatefulWidget {
  final List<GetChurchesChurches> churchArray;
  const HomeScreen({super.key, required this.churchArray});

  @override
  State<HomeScreen> createState() => HomeScreenWidget();
}

class HomeScreenWidget extends State<HomeScreen> {
  final SearchController controller = SearchController();
  Set<Need> selectedNeeds = {};
  double maxDistance = 0.0;
  List<String> get criteria => selectedNeeds.map((n) => n.label).toList();
  Set<String> districtFilters = {};
  final ScrollController scroller = ScrollController();
  Map<Need, Set<String>> subtagFilters = {};

  @override
  void dispose() {
    controller.dispose();
    scroller.dispose();
    super.dispose();
  }

  void openChurch(GetChurchesChurches church) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ChurchScreen(church: church)),
    );
  }

  Future<void> openFilters() async {
    final result = await showDialog<({Set<Need> filters, double distance, Set<String> districts, Map<Need, Set<String>> subtags})>(
      context: context,
      useSafeArea: true,
      builder: (context) => Dialog(
          clipBehavior: Clip.antiAlias,
          insetPadding: const EdgeInsets.all(15),
          child: SizedBox(
            child: TagScreen(
              initialFilters: selectedNeeds,
              initialDistance: maxDistance,
              initialSubtags: subtagFilters,
            ),
          ),
        ),
      );

      if (result != null && mounted) {
        setState(() {
          districtFilters = Set<String>.from(result.districts);
          selectedNeeds = result.filters;
          maxDistance = result.distance;
          subtagFilters = result.subtags;
        });
      }
  }

  bool matches(GetChurchesChurches c, String q) {
    final String query = q.toLowerCase();
    return c.name.toLowerCase().contains(query) ||
        c.address.toLowerCase().contains(query) ||
        c.tags.any((String t) => t.toLowerCase().contains(query));
  }

  bool tagsValid(GetChurchesChurches c, Set<Need> needs) {
    for (final need in needs) {
      final subs = subtagFilters[need];
      final wanted = (subs == null || subs.isEmpty) ? {need.label} : subs;
      if (c.tags.any((t) => wanted.any(t.contains))) return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final List<GetChurchesChurches> churches = widget.churchArray
      .where((c) => criteria.isEmpty || tagsValid(c, selectedNeeds))
      .where((c) => districtFilters.isEmpty || districtFilters.contains(c.district.stringValue))
      .toList();

    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(
        scrollCacheExtent: const ScrollCacheExtent.pixels(1500),
        physics: const ClampingScrollPhysics(),
        controller: scroller,
        slivers: [
          SliverAppBar(
            backgroundColor: AppColors.white,
            pinned: true,
            centerTitle: true,
            toolbarHeight: 80,
            scrolledUnderElevation: 0,
            surfaceTintColor: Colors.transparent,
            title: Image.asset(
              'assets/images/white_banner.jpeg',
              height: 50,
              fit: BoxFit.contain,
              semanticLabel: 'United Methodists of Arkansas',
            ),
            actions: [
              IconButton(
                tooltip: 'Filter by Criteria',
                icon: const Icon(Icons.arrow_upward),
                onPressed: _goToTop,
              ),
              const SizedBox(width: 10),
            ],
          ),
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(),
                child: buildHeader(context, churches),
              ),
            ),
          ),
          if (churches.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: MessageView(
                icon: Icons.church_outlined,
                title: 'No churches yet',
                message: 'Churches added to the network will appear here.',
              ),
            )
          else
            buildChurchList(churches),
          SliverToBoxAdapter(child: SizedBox(height: 30)),
        ],
      ),
    );
  }

  void _goToTop() {
    scroller.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  Widget buildHeader(BuildContext context, List<GetChurchesChurches> churches) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Find a ministry partner',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 4),
          Text(
            'Number of Churches: ${churches.length}',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final Widget search = buildSearch();
              final Widget filter = FilledButton.icon(
                onPressed: openFilters,
                icon: const Icon(Icons.tune_rounded),
                label: const Text('Filter by Criteria'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 56),
                  backgroundColor: AppColors.brandGreen,
                ),
              );
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [search, const SizedBox(height: 10), filter],
              );
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget buildSearch() {
    return SearchAnchor.bar(
      searchController: controller,
      barHintText: 'Search churches, towns or tags',
      barLeading: const Icon(Icons.search_rounded),
      constraints: const BoxConstraints(minHeight: 56),
      viewHintText: 'Search churches, towns or tags',
      onClose: () {
        controller.clear();
      },
      suggestionsBuilder: (BuildContext context, SearchController controller) {
        final String q = controller.text;
        final List<GetChurchesChurches> results = widget.churchArray.where((
          church,
        ) {
          final bool matchesDistrict =
              districtFilters.isEmpty ||
              districtFilters.contains(church.district.stringValue);
          return matchesDistrict && matches(church, q);
        }).toList();

        if (results.isEmpty) {
          return [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'No churches match "$q"',
                textAlign: TextAlign.center,
              ),
            ),
          ];
        }

        return results.map((GetChurchesChurches church) {
          return ListTile(
            leading: const Icon(Icons.church_outlined),
            title: Text(church.name),
            subtitle: Text(
              church.address,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: () {
              setState(() {
                controller.closeView(church.name);
              });
              openChurch(church);
            },
          );
        });
      },
    );
  }

  Widget buildChurchList(List<GetChurchesChurches> churches) {
    return SliverList(
      delegate: SliverChildListDelegate([
        for (final church in churches)
          ChurchCard(church: church, onTap: () => openChurch(church)),
      ]),
    );
  }
}
