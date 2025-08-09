import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:newup/widgets/top_filterbar.dart';

import 'data/models/startup_model.dart';
import 'data/provider/startup_provider.dart';
import 'startup_card.dart';


class TopIdeaScreen extends ConsumerStatefulWidget {
  const TopIdeaScreen({super.key});

  @override
  ConsumerState<TopIdeaScreen> createState() => _TopIdeaScreenState();
}

class _TopIdeaScreenState extends ConsumerState<TopIdeaScreen> {
  final filters = ["Top Rated", "Top Voted"];
  String selectedFilter = "Top Rated";

  List<Startup> getSortedStartups(List<Startup> startups) {
    final sorted = [...startups]; // copy so we don’t mutate provider state

    switch (selectedFilter) {
      case "Top Rated":
        sorted.sort((a, b) {
          final rd = b.rating.compareTo(a.rating);
          return rd != 0 ? rd : a.title.compareTo(b.title);
        });
        break;
      case "Top Voted":
        sorted.sort((a, b) {
          final vd = b.votes.compareTo(a.votes);
          return vd != 0 ? vd : a.title.compareTo(b.title);
        });
        break;
    }
    return sorted;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final startups = ref.watch(startupProvider).startups;
    /// this could be optimize and caches for optimization for scalable project. we should use server side sorted list to only shows n - chunk of list.
    final sortedStartups = getSortedStartups(startups);

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Text("Top Ideas", style: textTheme.headlineSmall),
                TopFilterBar(
                  filters: filters,
                  onSelected: (filter) {
                    setState(() => selectedFilter = filter);
                  },
                ),
              ],
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
                (context, ind) {
              final startup = sortedStartups[ind];
              return StartupCard(
                key: ValueKey(startup.id),
                id: startup.id,
                votePressed: (value) {
                  ref
                      .read(startupProvider.notifier)
                      .toggleVoteForStartup(value);
                },
                sharedPressed: (_) {},
                readPressed: (_) {},
              );
            },
            childCount: sortedStartups.length,
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.only(bottom: kBottomNavigationBarHeight + 24),
        ),
      ],
    );
  }
}
