import 'package:flutter/material.dart';
import 'package:ministry_outreach_network/theme/app_theme.dart';
import 'package:ministry_outreach_network/widgets/church_badges.dart';
import 'package:ministry_outreach_network/dataconnect_generated/generated.dart';

class TagScreen extends StatelessWidget {
  final Set<Need> initialFilters;
  final double initialDistance;
  final Map<Need, Set<String>> initialSubtags;
  const TagScreen({
    super.key,
    this.initialFilters = const {},
    this.initialSubtags = const {},
    this.initialDistance = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          tooltip: 'Close',
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text('Filter by Criteria'),
      ),
      body: FilterChipExample(
        initialFilters: initialFilters,
        initialDistance: initialDistance,
        initialSubtags: initialSubtags,
      ),
    );
  }
}

class FilterChipExample extends StatefulWidget {
  final Set<Need> initialFilters;
  final double initialDistance;
  final Map<Need, Set<String>> initialSubtags;
  const FilterChipExample({
    super.key,
    required this.initialFilters,
    required this.initialDistance,
    required this.initialSubtags,
  });

  @override
  State<FilterChipExample> createState() => FilterChipExampleState();
}

class FilterChipExampleState extends State<FilterChipExample> {
  late Set<Need> filters;
  Set<String> districtFilters = {};
  late double _currentValue;
  late Map<Need, Set<String>> subtagFilters;
  final Map<Need, MenuController> _menuControllers = {};
  
  @override
  void initState() {
    super.initState();
    filters = {...widget.initialFilters};
    _currentValue = widget.initialDistance;
    subtagFilters = {for (final e in widget.initialSubtags.entries) e.key: {...e.value}};
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final TextTheme textTheme = theme.textTheme;
    final ColorScheme scheme = theme.colorScheme;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
            children: [
              Text('Choose a ministry', style: textTheme.titleMedium),
              const SizedBox(height: 10),
              Text(
                'Show churches that serve these needs.',
                style: textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 15),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: Need.values.map((Need need) {
                  final bool selected = filters.contains(need);
                  final int subCount = subtagFilters[need]?.length ?? 0;
                  final MenuController controller = _menuControllers.putIfAbsent(need, MenuController.new);

                  return MenuAnchor(
                    controller: controller,
                    menuChildren: [
                      for (final String tag in need.subtags)
                        CheckboxMenuButton(
                          closeOnActivate: false,
                          value: subtagFilters[need]?.contains(tag) ?? false, 
                          onChanged: (bool? checked) {
                            setState(() {
                              final set = subtagFilters.putIfAbsent(need, () => {});
                              if (checked == true) {
                                set.add(tag);
                              } else {
                                set.remove(tag);
                              }
                            });
                          }, 
                          child: Text(tag.replaceAllMapped(RegExp(r'([A-Z])'), (match) => ' ${match.group(1)}'))
                        ),
                    ],
                    child: FilterChip(
                      avatar: selected
                          ? null
                          : Icon(need.icon, color: AppColors.brandGreen, size: 20),
                      label: Text(subCount > 0 ? '${need.label} ($subCount)' : need.label),
                      selected: selected,
                      selectedColor: AppColors.brandGreen.withValues(alpha: 0.2),
                      checkmarkColor: AppColors.brandGreen,
                      side: BorderSide(
                        color: selected ? AppColors.brandGreen : scheme.outlineVariant,
                      ),
                      onSelected: (bool isSelected) {
                        setState(() {
                          if (isSelected) {
                            filters.add(need);
                          } else {
                            filters.remove(need);
                            subtagFilters.remove(need); // drop subtags with their parent
                          }
                        });
                        if (isSelected) {
                          controller.open();
                        } else {
                          controller.close();
                        }
                      },
                    ),
                  );

                }).toList(),
              ),
              const SizedBox(height: 15),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Text(
                  filters.isEmpty
                      ? 'No ministries selected'
                      : 'Looking for: ${filters.map((Need m) => m.label).join(', ')}',
                  key: ValueKey(filters.length),
                  style: textTheme.labelLarge?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Divider(),
              ),
              Text('Choose a Distrct', style: textTheme.titleMedium),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: District.values.map((District district) {
                  return FilterChip(
                    label: Text(district.name),
                    selected: districtFilters.contains(district.name),
                    onSelected: (bool selected) {
                      setState(() {
                        if (selected) {
                          districtFilters.add(district.name);
                        } else {
                          districtFilters.remove(district.name);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Divider(),
              ),
              Row(
                children: [
                  Expanded(
                    child: Text('Distance', style: textTheme.titleMedium),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      _currentValue == 0
                          ? 'Any distance'
                          : '${_currentValue.round()} mi',
                      style: textTheme.labelLarge?.copyWith(
                        color: scheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Slider(
                value: _currentValue,
                min: 0.0,
                max: 315.0,
                divisions: 315,
                label: '${_currentValue.round()} mi',
                onChanged: (double newValue) {
                  setState(() {
                    _currentValue = newValue;
                  });
                },
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('0 mi', style: textTheme.bodySmall),
                    Text('315 mi', style: textTheme.bodySmall),
                  ],

                ),
              ),
            ],
          ),
        ),
        const Divider(),
        Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      filters.clear();
                      subtagFilters.clear();
                      districtFilters.clear();
                      _currentValue = 0.0;
                    });
                  },
                  child: const Text('Reset'),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: FilledButton(
                  key: const ValueKey('done_button'),
                  onPressed: () => Navigator.pop(
                    context,
                    (
                      filters: filters,
                      subtags: subtagFilters, 
                      distance: _currentValue, 
                      districts: districtFilters
                    ),
                  ),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
