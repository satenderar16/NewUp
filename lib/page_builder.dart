
import 'package:flutter/material.dart';
import 'package:newup/startup_creation.dart';
import 'package:newup/startup_screen.dart';
import 'package:newup/top_startup_screen.dart';


/// first route
class PageBuilder extends StatefulWidget {
  const PageBuilder({super.key});
  @override
  State<PageBuilder> createState() => _PageBuilderState();
}

class _PageBuilderState extends State<PageBuilder> {
  //page view
  late final PageController _pageController;

  // startupScreen is first page on page can be treated as home page:
  final _pages = <Widget>[StartupScreen(), TopIdeaScreen()];

  /// custom bottom bar function:
  int selectedIndex = 0;
  void _onItemTapped(int index) {
    if (selectedIndex == index) return;
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void initState() {
    _pageController = PageController();
    super.initState();
  }

  void pageChange(pageIndex) {
    setState(() {
      selectedIndex = pageIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      // edge to edge more immersive with nav and status bar
      extendBody: true,
      ///we can utilize custom scroll view as we need list inside a scroll child for smaller array size it should be fine to use
      body: PageView(
        controller: _pageController,
        onPageChanged: pageChange,
        children: _pages,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endContained,
      floatingActionButton: buildFloatingActionButton(colorScheme, context),
      bottomNavigationBar: buildNavBar(colorScheme),
    );
  }

  SafeArea buildNavBar(ColorScheme colorScheme) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              color: colorScheme.tertiaryContainer,

              elevation: 6,
              clipBehavior: Clip.hardEdge,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    // Home Button
                    _buildNavItem(
                      index: 0,
                      icon: Icons.home_outlined,
                      isSelected: selectedIndex == 0,
                      colorScheme: colorScheme,
                    ),
                    SizedBox(width: 8),

                    // List Button
                    _buildNavItem(
                      index: 1,
                      icon: Icons.list_alt_sharp,
                      isSelected: selectedIndex == 1,
                      colorScheme: colorScheme,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  FloatingActionButton buildFloatingActionButton(
      ColorScheme colorScheme,
      BuildContext context,
      ) {
    return FloatingActionButton(
      backgroundColor: colorScheme.tertiaryContainer,
      foregroundColor: colorScheme.onTertiaryContainer,
      onPressed: () {
        /// for complete layout navigator or go router can be used for navigation:
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (context) => StartupCreation()));
      },
      shape: CircleBorder(),
      child: Icon(Icons.add),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required bool isSelected,
    required ColorScheme colorScheme,
  }) {
    return InkWell(
      customBorder: const CircleBorder(),
      onTap: () => _onItemTapped(index),
      child: CircleAvatar(
        radius: 24,
        backgroundColor: isSelected
            ? colorScheme.primary.withAlpha(60)
            : Colors.transparent,
        child: Icon(
          icon,
          color: isSelected ? colorScheme.onTertiaryContainer : null,
          size: 24,
        ),
      ),
    );
  }
}
