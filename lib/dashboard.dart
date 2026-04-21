import 'package:expensetracker/About.dart';
import 'package:expensetracker/Categories.dart';
import 'package:expensetracker/Contact.dart';
import 'package:expensetracker/Report.dart';
import 'package:expensetracker/budget.dart';
import 'package:expensetracker/setting.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';

class ExpenseDashboard extends StatefulWidget {
  const ExpenseDashboard({super.key});

  @override
  State<ExpenseDashboard> createState() => _ExpenseDashboardState();
}

class _ExpenseDashboardState extends State<ExpenseDashboard> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // Sample data
  double totalIncome = 5000.0;
  double totalExpenses = 3420.0;
  void _openPageAndReopenDrawer(Widget page) {
    Navigator.pop(context); // close drawer first
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    ).then((_) {
      // when coming back
      _scaffoldKey.currentState?.openDrawer();
    });
  }

  final List<Map<String, dynamic>> expenses = [
    {"category": "Rent", "amount": 1200.0, "icon": Icons.home, "color": Colors.blue},
    {"category": "Groceries", "amount": 450.0, "icon": Icons.shopping_cart, "color": Colors.green},
    {"category": "Bills", "amount": 320.0, "icon": Icons.receipt, "color": Colors.orange},
    {"category": "Transportation", "amount": 280.0, "icon": Icons.directions_car, "color": Colors.purple},
    {"category": "Entertainment", "amount": 170.0, "icon": Icons.movie, "color": Colors.pink},
    {"category": "Healthcare", "amount": 200.0, "icon": Icons.medical_services, "color": Colors.red},
    {"category": "Others", "amount": 800.0, "icon": Icons.more_horiz, "color": Colors.teal},
  ];

  final List<Map<String, dynamic>> recentTransactions = [
    {"title": "Grocery Store", "amount": -85.50, "date": "Today", "category": "Groceries"},
    {"title": "Salary Deposit", "amount": 5000.0, "date": "Nov 1", "category": "Income"},
    {"title": "Electric Bill", "amount": -120.0, "date": "Yesterday", "category": "Bills"},
    {"title": "Fuel", "amount": -45.0, "date": "2 days ago", "category": "Transportation"},
    {"title": "Netflix", "amount": -15.99, "date": "Nov 20", "category": "Entertainment"},
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.poppinsTextTheme();
    double balance = totalIncome - totalExpenses;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xfff5f7fb),
      appBar: AppBar(
        title: Text("Monthly Budget Tracker", style: textTheme.titleMedium),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      drawer: _buildDrawer(context, textTheme),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddExpenseDialog(context),
        backgroundColor: Colors.blue,
        icon: const Icon(Icons.add),
        label: const Text("Add Expense"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Balance Overview Cards
            _buildBalanceCards(balance, textTheme),
            const SizedBox(height: 25),

            // Chart (Full Width)
            _buildExpenseTrendChart(textTheme),
            const SizedBox(height: 25),

            // Pie Chart (Full Width)
            _buildExpensePieChart(textTheme),
            const SizedBox(height: 25),

            // Expense Categories
            _buildExpenseCategories(textTheme),
            const SizedBox(height: 25),

            // Recent Transactions
            _buildRecentTransactions(textTheme),
          ],
        ),
      ),
    );
  }

  // Balance Cards
  Widget _buildBalanceCards(double balance, TextTheme textTheme) {
    return Row(
      children: [
        Expanded(
          child: _summaryCard(
            "Total Income",
            "\$${totalIncome.toStringAsFixed(0)}",
            Icons.arrow_downward,
            Colors.green,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _summaryCard(
            "Total Expenses",
            "\$${totalExpenses.toStringAsFixed(0)}",
            Icons.arrow_upward,
            Colors.red,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _summaryCard(
            "Balance",
            "\$${balance.toStringAsFixed(0)}",
            Icons.account_balance_wallet,
            balance >= 0 ? Colors.blue : Colors.orange,
          ),
        ),
      ],
    );
  }

  Widget _summaryCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 12),
          Text(title, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
          const SizedBox(height: 4),
          Text(value,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // Expense Trend Chart
  Widget _buildExpenseTrendChart(TextTheme textTheme) {
    return Container(
      height: 300,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Monthly Expense Trend", style: textTheme.titleMedium),
          const SizedBox(height: 15),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: true, drawVerticalLine: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      getTitlesWidget: (value, _) {
                        return Text('\$${value.toInt()}',
                            style: const TextStyle(fontSize: 10));
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, _) {
                        const weeks = ["W1", "W2", "W3", "W4"];
                        if (value < 0 || value > 3) return const SizedBox();
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(weeks[value.toInt()]),
                        );
                      },
                    ),
                  ),
                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    isCurved: true,
                    color: Colors.blue,
                    barWidth: 3,
                    belowBarData:
                    BarAreaData(show: true, color: Colors.blue.withOpacity(.15)),
                    dotData: FlDotData(show: true),
                    spots: const [
                      FlSpot(0, 750),
                      FlSpot(1, 920),
                      FlSpot(2, 850),
                      FlSpot(3, 900),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Expense Pie Chart
  Widget _buildExpensePieChart(TextTheme textTheme) {
    return Container(
      height: 300,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Column(
        children: [
          Text("Expense Breakdown", style: textTheme.titleSmall),
          const SizedBox(height: 20),
          Expanded(
            child: PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 40,
                sections: expenses.map((expense) {
                  final percentage = (expense["amount"] / totalExpenses) * 100;
                  return PieChartSectionData(
                    color: expense["color"],
                    value: expense["amount"],
                    title: '${percentage.toStringAsFixed(0)}%',
                    radius: 60,
                    titleStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Expense Categories
  Widget _buildExpenseCategories(TextTheme textTheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Expense Categories", style: textTheme.titleMedium),
          const SizedBox(height: 15),
          ...expenses.map((expense) {
            final percentage = (expense["amount"] / totalExpenses) * 100;
            return Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: (expense["color"] as Color).withOpacity(.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(expense["icon"] as IconData,
                            color: expense["color"] as Color, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(expense["category"],
                                style: const TextStyle(fontWeight: FontWeight.w600)),
                            const SizedBox(height: 4),
                            LinearProgressIndicator(
                              value: percentage / 100,
                              backgroundColor: Colors.grey[200],
                              color: expense["color"] as Color,
                              minHeight: 6,
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text("\$${expense["amount"]}",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // Recent Transactions
  Widget _buildRecentTransactions(TextTheme textTheme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [const BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Recent Transactions", style: textTheme.titleMedium),
              TextButton(
                onPressed: () {},
                child: const Text("View All"),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...recentTransactions.map((transaction) {
            final isIncome = transaction["amount"] >= 0;
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isIncome
                      ? Colors.green.withOpacity(.1)
                      : Colors.red.withOpacity(.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  isIncome ? Icons.arrow_downward : Icons.arrow_upward,
                  color: isIncome ? Colors.green : Colors.red,
                ),
              ),
              title: Text(transaction["title"],
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(transaction["date"]),
              trailing: Text(
                "${isIncome ? '+' : ''}\$${transaction["amount"].abs().toStringAsFixed(2)}",
                style: TextStyle(
                  color: isIncome ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // Drawer
  Widget _buildDrawer(BuildContext context, TextTheme textTheme) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue, Colors.blueAccent],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 35, color: Colors.blue),
                ),
                const SizedBox(height: 10),
                Text("John Doe",
                    style: textTheme.titleMedium?.copyWith(color: Colors.white)),
                Text("johndoe@email.com",
                    style: const TextStyle(color: Colors.white70, fontSize: 13)),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text("Dashboard"),
            onTap: () {
              Navigator.pop(context); // stay on dashboard
            },
          ),

          ListTile(
            leading: const Icon(Icons.account_balance_wallet),
            title: const Text("Budget"),
            onTap: () {
              _openPageAndReopenDrawer(const BudgetPage());
            },
          ),

          ListTile(
            leading: const Icon(Icons.bar_chart),
            title: const Text("Reports"),
            onTap: () {
              _openPageAndReopenDrawer(const ReportsPage());
            },
          ),

          ListTile(
            leading: const Icon(Icons.category),
            title: const Text("Categories"),
            onTap: () {
              _openPageAndReopenDrawer(const CategoriesPage());
            },
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Settings"),
            onTap: () {
              _openPageAndReopenDrawer(const SettingsPage());

            },
          ),

          ListTile(
            leading: const Icon(Icons.contact_support),
            title: const Text("Contact Us"),
            onTap: () {
              _openPageAndReopenDrawer(const ContactUsPage());

            },
          ),

          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text("About"),
            onTap: () {
              _openPageAndReopenDrawer(const AboutPage());

            },
          ),

        ],
      ),
    );
  }

  // Add Expense Dialog
  void _showAddExpenseDialog(BuildContext context) {
    final TextEditingController titleController = TextEditingController();
    final TextEditingController amountController = TextEditingController();
    String selectedCategory = "Groceries";

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add Expense"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: "Title",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Amount",
                  prefixText: "\$ ",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
                value: selectedCategory,
                decoration: const InputDecoration(
                  labelText: "Category",
                  border: OutlineInputBorder(),
                ),
                items: expenses.map((e) {
                  return DropdownMenuItem<String>(
                    value: e["category"] as String,
                    child: Text(e["category"] as String),
                  );
                }).toList(),
                onChanged: (value) {
                  selectedCategory = value!;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              // Add expense logic here
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Expense added successfully!")),
              );
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }
}
