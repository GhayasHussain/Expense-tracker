import 'package:flutter/material.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  List<CategoryItem> categories = [
    CategoryItem("Food & Dining", Icons.restaurant_rounded, Colors.orange, 8500, 45),
    CategoryItem("Transport", Icons.directions_car_rounded, Colors.blue, 5200, 28),
    CategoryItem("Shopping", Icons.shopping_bag_rounded, Colors.pink, 12300, 65),
    CategoryItem("Bills & Utilities", Icons.receipt_long_rounded, Colors.red, 6800, 38),
    CategoryItem("Entertainment", Icons.movie_rounded, Colors.purple, 3200, 18),
    CategoryItem("Health & Fitness", Icons.favorite_rounded, Colors.green, 4100, 22),
    CategoryItem("Education", Icons.school_rounded, Colors.indigo, 7500, 42),
    CategoryItem("Travel", Icons.flight_rounded, Colors.teal, 15000, 80),
    CategoryItem("Groceries", Icons.local_grocery_store_rounded, Colors.amber, 9200, 50),
    CategoryItem("Personal Care", Icons.spa_rounded, Colors.pinkAccent, 2800, 15),
    CategoryItem("Gifts & Donations", Icons.card_giftcard_rounded, Colors.deepOrange, 3500, 19),
    CategoryItem("Insurance", Icons.security_rounded, Colors.blueGrey, 5000, 27),
  ];

  void _showAddCategoryDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddCategorySheet(
        onAdd: (category) {
          setState(() {
            categories.add(category);
          });
        },
      ),
    );
  }

  void _editCategory(int index) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddCategorySheet(
        category: categories[index],
        onAdd: (category) {
          setState(() {
            categories[index] = category;
          });
        },
      ),
    );
  }

  void _deleteCategory(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Delete Category',
          style: TextStyle(color: Colors.black),
        ),
        content: Text(
          'Are you sure you want to delete "${categories[index].name}"?',
          style: const TextStyle(color: Colors.black87),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                categories.removeAt(index);
              });
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],

      appBar: AppBar(
        title: const Text(
          'Categories',
          style: TextStyle(color: Colors.black),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddCategoryDialog,
        backgroundColor: Colors.blueAccent,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text(
          "New Category",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: Column(
        children: [
          // HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              boxShadow: [
                BoxShadow(
                  color: Colors.indigo.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                const Text(
                  "Total Categories",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "${categories.length}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Manage your spending categories",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          // LIST
          Expanded(
            child: categories.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.category_outlined,
                      size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No categories yet',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap + to add your first category',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return _buildCategoryCard(categories[index], index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(CategoryItem category, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),

        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: category.color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(category.icon, color: category.color),
        ),

        title: Text(
          category.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "PKR ${category.amount}",
              style: const TextStyle(color: Colors.black87),
            ),
            const SizedBox(height: 6),
            LinearProgressIndicator(
              value: category.percentage / 100,
              backgroundColor: Colors.grey[200],
              color: category.color,
            ),
            const SizedBox(height: 4),
            Text(
              "${category.percentage}% of budget",
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
          ],
        ),

        trailing: PopupMenuButton(
          icon: const Icon(Icons.more_vert, color: Colors.black54),
          itemBuilder: (context) => [
            PopupMenuItem(
              child: const Text("Edit"),
              onTap: () {
                Future.delayed(
                  Duration.zero,
                      () => _editCategory(index),
                );
              },
            ),
            PopupMenuItem(
              child: const Text(
                "Delete",
                style: TextStyle(color: Colors.red),
              ),
              onTap: () {
                Future.delayed(
                  Duration.zero,
                      () => _deleteCategory(index),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class AddCategorySheet extends StatefulWidget {
  final CategoryItem? category;
  final Function(CategoryItem) onAdd;

  const AddCategorySheet({
    super.key,
    this.category,
    required this.onAdd,
  });

  @override
  State<AddCategorySheet> createState() => _AddCategorySheetState();
}

class _AddCategorySheetState extends State<AddCategorySheet> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _amountController;
  late TextEditingController _percentageController;

  IconData _selectedIcon = Icons.category_rounded;
  Color _selectedColor = Colors.blue;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.category?.name ?? '');
    _amountController = TextEditingController(text: widget.category?.amount.toString() ?? '');
    _percentageController = TextEditingController(text: widget.category?.percentage.toString() ?? '');

    if (widget.category != null) {
      _selectedIcon = widget.category!.icon;
      _selectedColor = widget.category!.color;
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      widget.onAdd(
        CategoryItem(
          _nameController.text,
          _selectedIcon,
          _selectedColor,
          double.parse(_amountController.text),
          int.parse(_percentageController.text),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.category == null ? "Add Category" : "Edit Category",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),

            TextFormField(
              controller: _amountController,
              decoration: const InputDecoration(labelText: "Amount"),
              keyboardType: TextInputType.number,
            ),

            TextFormField(
              controller: _percentageController,
              decoration: const InputDecoration(labelText: "Percentage"),
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _submit,
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryItem {
  final String name;
  final IconData icon;
  final Color color;
  final double amount;
  final int percentage;

  CategoryItem(
      this.name,
      this.icon,
      this.color,
      this.amount,
      this.percentage,
      );
}