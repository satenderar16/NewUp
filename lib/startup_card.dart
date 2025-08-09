import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:newup/data/models/startup_model.dart';
import 'package:newup/widgets/cupertino_style.dart';

import 'data/provider/startup_provider.dart';

class StartupCard extends ConsumerStatefulWidget {
  const StartupCard({
    super.key,
    required this.votePressed,
    required this.sharedPressed,
    required this.readPressed,
    required this.id,
  });

  /// here String represent the id of each idea.
  /// utilized by list builder or so
  final ValueChanged<String> votePressed;
  final ValueChanged<String> sharedPressed;
  final ValueChanged<String> readPressed;
  final String id;

  @override
  ConsumerState<StartupCard> createState() => _StartupCardState();
}

class _StartupCardState extends ConsumerState<StartupCard> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = TextTheme.of(context);
    final startup = ref.watch(
      startupProvider.select((s) => s.startupMap[widget.id]),
    )!;

    return Card(
      elevation: 0,
      color: colorScheme.surface,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: colorScheme.surfaceContainer),
      ),
      clipBehavior: Clip.none,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    startup.title,
                    style: textTheme.headlineSmall?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                styleCupertino(
                  child: _voteIcon(startup, textTheme),
                  onPressed: () => widget.votePressed(startup.id),
                ),
              ],
            ),
            Text(startup.tagline),
            Row(
              children: [
                styleCupertino(
                  child: const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 4.0,
                    ),
                    child: Text("Details"),
                  ),
                  onPressed: () {
                    // widget.readPressed(widget.startUp.id);
                    _showBottomSheet(context, colorScheme, textTheme,startup.id);
                  },
                ),
                const Spacer(),
                styleCupertino(onPressed: null, child: _ratingChip(startup)),
                styleCupertino(
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Icon(
                      Icons.ios_share_rounded,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  onPressed: () => widget.sharedPressed(startup.id),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _voteIcon(Startup startup, TextTheme textTheme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          Icon(
            startup.isVoted
                ? Icons.favorite_rounded
                : Icons.favorite_outline_rounded,
            color: Colors.red,
          ),
          Text(startup.votes.toString(), style: textTheme.labelSmall),
        ],
      ),
    );
  }

  Widget _ratingChip(Startup startup) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_half_rounded, color: Colors.amber),
          Text("${startup.rating} (${startup.ratingCount})"),
        ],
      ),
    );
  }

  CupertinoButton cupertinoCard({
    required context,
    required VoidCallback? onPressed,
    required Widget? child,
    Color bgColor = Colors.transparent,
  }) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return CupertinoButton(
      padding: EdgeInsets.zero,
      sizeStyle: CupertinoButtonSize.medium,
      onPressed: onPressed,
      child: Card(
        elevation: 0,
        color: bgColor,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: colorScheme.surfaceContainerHighest),
          borderRadius: BorderRadius.circular(16),
        ),
        child: child,
      ),
    );
  }

  void _showBottomSheet(
    BuildContext context,
    ColorScheme colorScheme,
    TextTheme textTheme,
      String id
  ) {

    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      backgroundColor: colorScheme.surface,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return buildBottomSheet(context, id, textTheme, colorScheme);
      },
    );
  }

  ConstrainedBox buildBottomSheet(BuildContext context, String id, TextTheme textTheme, ColorScheme colorScheme) {
    return ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height*.8),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: 16,
                left: 16,
                right: 16,
                top: 8,
              ),
              child: Consumer(
                builder: (context,ref,child) {
                  final startup = ref.watch(startupProvider).startupMap[id]!;
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8,
                    children: [
                      // Center(
                      //   child: Container(
                      //     width: 60,
                      //     height: 5,
                      //     margin: EdgeInsets.only(bottom: 12),
                      //     decoration: BoxDecoration(
                      //       color: colorScheme.outlineVariant,
                      //       borderRadius: BorderRadius.circular(5),
                      //     ),
                      //   ),
                      // ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Column(
                              crossAxisAlignment:CrossAxisAlignment.start,
                              spacing: 4,
                              children: [
                                Text(startup.title, style: textTheme.titleLarge?.copyWith(color: colorScheme.onPrimaryContainer)),
                                Wrap(
                                  children: [
                                    styleCupertino(onPressed: null, child: Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 4.0,horizontal: 8),
                                      ///date formate for handling multiple date from and duration:
                                      child: Text(DateFormat('d MMM, yyyy').format(startup.createdAt)),
                                    )),
                                    styleCupertino(onPressed: null, child: _ratingChip(startup)),

                                    styleCupertino(onPressed: ()=>ref.read(startupProvider.notifier).toggleVoteForStartup(startup.id), child: _voteIcon(startup, textTheme)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          styleCupertino(onPressed: null, child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Icon(
                              Icons.ios_share_rounded,
                              color: colorScheme.onSurface,
                            ),
                          ),),

                        ],
                      ),


                      Text(
                        startup.tagline,
                      ),
                      Text(startup.description,style: textTheme.bodyLarge,),
                    ],
                  );
                }
              ),
            ),
          ),
        ),
      );
  }
}
