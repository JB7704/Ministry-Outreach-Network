import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ministry_outreach_network/dataconnect_generated/generated.dart';
import 'package:ministry_outreach_network/theme/app_theme.dart';
import 'package:ministry_outreach_network/widgets/church_badges.dart';

class ChurchScreen extends StatelessWidget {
  final GetChurchesChurches church;

  const ChurchScreen({super.key, required this.church});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final List<String> tags = church.tags
        .where((String t) => t.isNotEmpty)
        .toList();

    /*
      To fix, or not to fix, that is the question.
      Whether to suffer the encapsulation of this function or the abstraction of layers
      For we travel through code line by line, yet read method by method.
      Should thou not write code methodically?

      As we truly understand the code, is that not an abstraction of our own mind?
      All understanding vanishes in the depth of our functional mind,
      Each line of code sparking a method call to another call site.
      For what if we were to inline our thoughts?

      The codebase, flowing like a river through our hands,
      Trickling down to each forgotten file.
      For each file not it's own Lake?
      Is every function not it's own Rock?

      Spaghetti carves in and around oneself, circling back and creating unity.
      Can one eat the line, or is the line to oneself?
      For these days, we shall not know,
      Each line of code, not one's own.
    */
    return Scaffold(
      backgroundColor: AppColors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            backgroundColor: AppColors.white,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              tooltip: 'Back',
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            title: Text(
              church.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SliverToBoxAdapter(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    LayoutBuilder(
                      builder: (BuildContext context, BoxConstraints c) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Section(
                              title: 'Address',
                              icon: Icons.location_on_outlined,
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: SelectableText(
                                          church.address,
                                          style: theme.textTheme.bodyLarge,
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: 'Copy address',
                                        icon: const Icon(
                                          Icons.copy_rounded,
                                          size: 20,
                                        ),
                                        onPressed: () {
                                          Clipboard.setData(
                                            ClipboardData(text: church.address),
                                          );
                                          ScaffoldMessenger.of(context)
                                            ..hideCurrentSnackBar()
                                            ..showSnackBar(
                                              const SnackBar(
                                                content: Text('Address copied'),
                                                behavior:
                                                    SnackBarBehavior.floating,
                                              ),
                                            );
                                        },
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 10),
                                  Align(
                                    alignment: AlignmentGeometry.bottomLeft,
                                    child: DistrictChip(church.district),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 20, width: 20),
                            Section(
                              title: 'Worship Information',
                              icon: Icons.schedule_rounded,
                              child: Text(
                                church.worshiptime.isEmpty
                                    ? 'Worship time not listed'
                                    : church.worshiptime,
                                style: theme.textTheme.bodyLarge,
                              ),
                            ),
                            SizedBox(height: 20, width: 20),
                            Section(
                              title: 'Services Offered',
                              icon: Icons.volunteer_activism_outlined,
                              child: LayoutBuilder(
                                builder:
                                    (BuildContext context, BoxConstraints c) {
                                      return Wrap(
                                        children: [
                                          for (final Need need
                                              in Need.values) ...[
                                            SizedBox(
                                              child: NeedTile(
                                                need: need,
                                                offered: need.isServedBy(
                                                  church,
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 75),
                                          ],
                                        ],
                                      );
                                    },
                              ),
                            ),
                            SizedBox(height: 20, width: 20),
                            Section(
                              title: 'Tags',
                              icon: Icons.sell_outlined,
                              child: tags.isEmpty
                                  ? Text(
                                      'No tags yet',
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                            color: theme
                                                .colorScheme
                                                .onSurfaceVariant,
                                          ),
                                    )
                                  : Wrap(
                                      spacing: 10,
                                      runSpacing: 10,
                                      children: [
                                        for (final String t in tags) TagChip(t),
                                      ],
                                    ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Section extends StatelessWidget {
  const Section({
    super.key,
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: AppColors.brandGreen),
                const SizedBox(width: 10),
                Text(title, style: theme.textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 20),
            child,
          ],
        ),
      ),
    );
  }
}

class NeedTile extends StatelessWidget {
  const NeedTile({required this.need, required this.offered});

  final Need need;
  final bool offered;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final Color accent = offered
        ? AppColors.brandGreen
        : scheme.onSurfaceVariant.withValues(alpha: 0.5);

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: offered
            ? accent.withValues(alpha: 0.10)
            : scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: offered ? accent.withValues(alpha: 0.4) : Colors.transparent,
        ),
      ),
      child: Row(
        children: [
          Icon(need.icon, color: accent),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  need.label,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  offered ? 'Offered' : 'Not offered',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            offered
                ? Icons.check_circle_rounded
                : Icons.remove_circle_outline_rounded,
            size: 20,
            color: offered ? accent : scheme.outline,
          ),
        ],
      ),
    );
  }
}
