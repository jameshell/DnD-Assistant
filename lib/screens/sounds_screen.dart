import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme_provider.dart';

class SoundsScreen extends StatefulWidget {
  const SoundsScreen({super.key});

  @override
  SoundsScreenState createState() => SoundsScreenState();
}

class SoundsScreenState extends State<SoundsScreen> with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _localSearchController = TextEditingController();
  final List<String> _allItems = ['Sound 1', 'Sound 2', 'Sound 3', 'Ambient Noise', 'Rain', 'Forest', 'Ocean'];
  List<String> _filteredItems = [];
  List<String> _localItems = [];
  List<String> _filteredLocalItems = [];

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _filteredItems = _allItems;
    _filteredLocalItems = _localItems;
    _searchController.addListener(_filterItems);
    _localSearchController.addListener(_filterLocalItems);
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _localSearchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _filterItems() {
    setState(() {
      _filteredItems = _allItems.where((item) => item.toLowerCase().contains(_searchController.text.toLowerCase())).toList();
    });
  }

  void _filterLocalItems() {
    setState(() {
      _filteredLocalItems = _localItems.where((item) => item.toLowerCase().contains(_localSearchController.text.toLowerCase())).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sounds')),
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Browse'),
              Tab(text: 'Local'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Browse tab
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Consumer<ThemeProvider>(
                        builder: (context, themeProvider, child) {
                          return TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: 'Search sounds...',
                              prefixIcon: Icon(Icons.search),
                              border: OutlineInputBorder(),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: themeProvider.currentTheme.primaryColor),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _filteredItems.length,
                        itemBuilder: (context, index) {
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      _filteredItems[index],
                                      style: const TextStyle(fontSize: 18),
                                    ),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.play_arrow),
                                        onPressed: () {
                                          // TODO: Implement play functionality
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.pause),
                                        onPressed: () {
                                          // TODO: Implement pause functionality
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.stop),
                                        onPressed: () {
                                          // TODO: Implement stop functionality
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.download),
                                        onPressed: () {
                                          // TODO: Implement download functionality
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                // Local tab
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Consumer<ThemeProvider>(
                        builder: (context, themeProvider, child) {
                          return TextField(
                            controller: _localSearchController,
                            decoration: InputDecoration(
                              hintText: 'Search local sounds...',
                              prefixIcon: Icon(Icons.search),
                              border: OutlineInputBorder(),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: themeProvider.currentTheme.primaryColor),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _filteredLocalItems.length,
                        itemBuilder: (context, index) {
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      _filteredLocalItems[index],
                                      style: const TextStyle(fontSize: 18),
                                    ),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.remove),
                                        onPressed: () {
                                          setState(() {
                                            _localItems.remove(_filteredLocalItems[index]);
                                            _filterLocalItems();
                                          });
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.play_arrow),
                                        onPressed: () {
                                          // TODO: Implement play functionality
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.pause),
                                        onPressed: () {
                                          // TODO: Implement pause functionality
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.stop),
                                        onPressed: () {
                                          // TODO: Implement stop functionality
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.download),
                                        onPressed: () {
                                          // TODO: Implement download functionality
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}