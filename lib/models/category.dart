class Category {
  Category({required this.name, required this.items, this.isExpanded = false});

  final String name;
  final List<String> items;
  bool isExpanded;
}
