import 'package:flutter/material.dart';

class TopFilterBar extends StatefulWidget {
  final List<String> filters;
  final void Function(String filter) onSelected;

  const TopFilterBar({
    super.key,
    required this.filters,
    required this.onSelected,
  });

  @override
  State<TopFilterBar> createState() => _TopFilterBarState();
}

class _TopFilterBarState extends State<TopFilterBar> {
  late String selectedFilter;

  @override
  void initState() {
    selectedFilter = widget.filters.isEmpty
        ? "Filters list is empty"
        : widget.filters[0];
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
              label: Text(
                filter,
                style: TextStyle(
                  overflow: TextOverflow.visible,
                  color: isSelected
                      ? colorScheme.onTertiaryContainer
                      : colorScheme.onSurfaceVariant,
                ),
              ),
              side: BorderSide(
                color: isSelected
                    ? colorScheme.tertiaryContainer
                    : colorScheme.surfaceContainerHigh,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              backgroundColor: colorScheme.surface,
              selectedColor: colorScheme.tertiaryContainer,
              selected: isSelected,
              onSelected: (_) {
                setState(() {
                  selectedFilter = filter;
                });
                widget.onSelected(selectedFilter);
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
