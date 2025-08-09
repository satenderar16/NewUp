import 'package:flutter/material.dart';
/// we pass more theme related parameters for more ui customization for this project it is more then sufficient only required filter chips two list top ideas and list ideas:
/// this could be inherited form the top_filterbar, or simple filter bar with extra reverse bool , for now we directly utilize this.

class FilterChipsBar extends StatefulWidget {
  final List<String> filters;
  final void Function(String filter, bool reverse) onSelected;

  const FilterChipsBar({
    super.key,
    required this.filters,
    required this.onSelected,
  });

  @override
  State<FilterChipsBar> createState() => _FilterChipsBarState();
}

class _FilterChipsBarState extends State<FilterChipsBar> {
  late String selectedFilter;
  bool reverse = false;
@override
  void initState() {
  selectedFilter = widget.filters.isEmpty?"Filters list is empty":widget.filters[0];
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: widget.filters.map((filter) {
          final isSelected = selectedFilter == filter;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: ChoiceChip(
              showCheckmark: false,
              avatar:isSelected ?Icon(reverse?Icons.arrow_downward_rounded:Icons.arrow_upward_outlined) :null,
              label: Text(
                filter,
                style: TextStyle(
                  ///ensuring no overflow condition apply, notice an bug todo
                  overflow: TextOverflow.visible, // Ensure no fade
                  color: isSelected ? colorScheme.onTertiaryContainer : colorScheme.onSurfaceVariant,
                ),
              ),
              side:   BorderSide(color:isSelected?colorScheme.tertiaryContainer: colorScheme.surfaceContainerHigh),
              shape: RoundedRectangleBorder(

                borderRadius: BorderRadius.circular(20),
              ),

              backgroundColor:  colorScheme.surface,
              selectedColor: colorScheme.tertiaryContainer,
              selected: isSelected,
              onSelected: (_) {
                setState(() {
                  if (selectedFilter == filter) {
                    reverse = !reverse; // Toggle if already selected
                  } else {
                    selectedFilter = filter;
                    reverse = false; // Reset reverse when changing filter
                  }
                });
                // debugPrint("chip is now active with: $filter and reverse is: $reverse");
                widget.onSelected(selectedFilter, reverse);
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
