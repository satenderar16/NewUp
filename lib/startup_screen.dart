import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:newup/data/models/startup_model.dart';
import 'package:newup/theme/theme_provider.dart';
import 'package:newup/widgets/filter_bar.dart';
import 'data/provider/startup_provider.dart';
import 'startup_card.dart';

class StartupScreen extends ConsumerStatefulWidget {
  const StartupScreen({super.key});

  @override
  ConsumerState<StartupScreen> createState() => _IdeaScreenState();
}

class _IdeaScreenState extends ConsumerState<StartupScreen> {
  String? userProfile = "assets/user_profile.jpg";
  String userFallback = "assets/user_fallback.png";
/// we could also use enum instead of filter list:
  final List<String> filters = ['name', 'latest'];
  String selectedFilter = 'name';
  bool reverse = false;
  final FocusNode _focusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final startupState = ref.watch(startupProvider);
    final startUps = getSortedStartups(startupState.startups);




    if (startupState.isLoading) {
      return Center(child: CircularProgressIndicator());
    }
    if (startupState.error != null) {
      debugPrint("Error : ${startupState.error.toString()}");
      return Center(child: Text("Oops found broke"));
    }
    return CustomScrollView(
      slivers: [
        buildSliverAppBar(textTheme, colorScheme),
        buildListTitle(colorScheme, textTheme),
        buildSliverList(startUps),
        const SliverPadding(
          padding: EdgeInsets.only(bottom: kBottomNavigationBarHeight + 24),
        ),
      ],
    );
  }

  SliverList buildSliverList(List<Startup> startUps) {
    return SliverList(
        delegate: SliverChildBuilderDelegate((context, ind) {
          final startup = startUps[ind];
          return StartupCard(
            key: ValueKey(startup.id),
            id: startup.id,
            votePressed: (String value) {
              ref.read(startupProvider.notifier).toggleVoteForStartup(value);
            },
            sharedPressed: (_) {},
            readPressed: (_) {},
          );
        }, childCount: startUps.length),
      );
  }

  SliverToBoxAdapter buildListTitle(ColorScheme colorScheme, TextTheme textTheme) {
    return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              _searchBar(colorScheme),
              Text("Ideas", style: textTheme.titleLarge),
              FilterChipsBar(
                filters: filters,
                onSelected: (filter, rev) {
                  setState(() {
                    selectedFilter = filter;
                    reverse = rev;
                  });
                },
              ),
            ],
          ),
        ),
      );
  }

  SliverAppBar buildSliverAppBar(TextTheme textTheme, ColorScheme colorScheme) {
    return SliverAppBar(
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Hello, Satender",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              'Welcome to NewUp',
              style: textTheme.labelMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(themeModeProvider.notifier).toggleTheme();
            },
            icon: Icon(themeModeIcon(ref.watch(themeModeProvider))),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: CircleAvatar(
              backgroundImage: AssetImage(userProfile ?? userFallback),
            ),
          ),
        ],
      );
  }

  SearchBar _searchBar(ColorScheme colorScheme) {
    return SearchBar(
      focusNode: _focusNode,
      hintText: 'Search',
      autoFocus: false,
      padding: WidgetStateProperty.all(const EdgeInsets.all(8)),
      elevation: WidgetStateProperty.all(0),
      backgroundColor: WidgetStateProperty.all(Colors.transparent),
      side: WidgetStateProperty.all(
        BorderSide(color: colorScheme.surfaceContainerHighest),
      ),
      trailing: [
        CircleAvatar(
          backgroundColor: colorScheme.surface,
          child: const Icon(Icons.search_rounded),
        ),
      ],

      onTapOutside: (value){
        FocusScope.of(context).requestFocus(FocusNode());
      },
      onChanged: (query) {
        // TODO: implement search with debounce
      },
    );
  }

  List<Startup> getSortedStartups(List<Startup> startups) {
    final sorted = [...startups];
    switch (selectedFilter) {
      case 'name':
        sorted.sort((a, b) => a.title.compareTo(b.title));
        break;
      case 'latest':
        sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
    }

    return reverse ? sorted.reversed.toList() : sorted;
  }

  IconData themeModeIcon(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return Icons.light_mode_outlined;
      case ThemeMode.dark:
        return Icons.bedtime_outlined;
      case ThemeMode.system:
        return Icons.brightness_auto_outlined;
    }
  }

}
