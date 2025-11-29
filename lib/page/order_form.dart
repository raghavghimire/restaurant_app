import 'package:flutter/material.dart';
import 'package:food_app/page/order_report.dart';
import 'package:food_app/page/table__management.dart';
import 'package:food_app/page/table_management.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

// ===================== MODEL CLASSES =====================
class MenuItem {
  final int id;
  final String name;
  final double price;
  final String image;

  MenuItem({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unnamed',
      price: (json['price'] is num) ? (json['price'] as num).toDouble() : 0,
      image: json['image'] ?? '',
    );
  }
}

class OrderItem {
  final MenuItem menuItem;
  int quantity;

  OrderItem({required this.menuItem, this.quantity = 1});
}

// ===================== TABLE STORAGE =====================
class TableOrderStorage {
  static Map<String, List<OrderItem>> tableOrders = {
    'T1': [],
    'T2': [],
    'T3': [],
    'T4': [],
  };

  static Map<String, int> tableGuests = {
    'T1': 0,
    'T2': 0,
    'T3': 0,
    'T4': 0,
  };

  static void assignOrderToTable(
      String table, List<OrderItem> orders, int guests) {
    tableOrders[table] = orders
        .map((e) => OrderItem(menuItem: e.menuItem, quantity: e.quantity))
        .toList();

    tableGuests[table] = guests;
  }

  static List<OrderItem> getOrders(String table) {
    return tableOrders[table] ?? [];
  }

  static int getGuestCount(String table) {
    return tableGuests[table] ?? 0;
  }
}

// ===================== MAIN PAGE =====================
class OrderManagementPage extends StatefulWidget {
  const OrderManagementPage(
      {super.key,
      required this.tableName,
      required this.existingOrders,
      required this.onOrderUpdate});

  final String tableName;
  final List<OrderItem> existingOrders;
  final void Function(List<OrderItem> newOrders) onOrderUpdate;

  @override
  State<OrderManagementPage> createState() => _OrderManagementPageState();
}

class _OrderManagementPageState extends State<OrderManagementPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<OrderItem> currentOrder = [];
  String? selectedTable;
  int guestCount = 1;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    currentOrder = widget.existingOrders;
  }

  void addToOrder(MenuItem item, int quantity) {
    if (!mounted) return;
    setState(() {
      final index = currentOrder.indexWhere((o) => o.menuItem.id == item.id);
      if (index >= 0) {
        currentOrder[index].quantity += quantity;
      } else {
        currentOrder.add(OrderItem(menuItem: item, quantity: quantity));
      }
    });
  }

  double get totalCost => currentOrder.fold(
      0, (sum, item) => sum + (item.menuItem.price * item.quantity));

  int get totalItems =>
      currentOrder.fold(0, (sum, item) => sum + item.quantity);

  void assignOrderToTable(String table) {
    if (currentOrder.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Add items before assigning to table!")),
      );
      return;
    }
    TableOrderStorage.assignOrderToTable(
        selectedTable!, currentOrder, guestCount);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text("Order assigned to $table for $guestCount guest(s)")),
    );
    if (!mounted) return;
    setState(() {
      currentOrder.clear();
      selectedTable = table;
    });
  }

  Future<void> showTableDialog() async {
    int tempGuest = guestCount;
    await showDialog(
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (context, dialogSetState) {
            return AlertDialog(
              title: const Text("Select Table & Guests"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Wrap(
                    spacing: 12,
                    children: ['A1', 'A2', 'A3', 'A4'].map((table) {
                      return ChoiceChip(
                        label: Text(table),
                        selected: selectedTable == table,
                        onSelected: (_) {
                          dialogSetState(() {
                            selectedTable = table;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                          onPressed: () {
                            if (tempGuest > 1)
                              dialogSetState(() => tempGuest--);
                          },
                          icon: const Icon(Icons.remove_circle_outline)),
                      Text(tempGuest.toString(),
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      IconButton(
                          onPressed: () {
                            dialogSetState(() => tempGuest++);
                          },
                          icon: const Icon(Icons.add_circle_outline)),
                    ],
                  )
                ],
              ),
              actions: [
                ElevatedButton(
                  onPressed: () {
                    if (!mounted) return;
                    setState(() {
                      guestCount = tempGuest;
                    });
                    if (selectedTable != null) {
                      assignOrderToTable(selectedTable!);
                    }
                    Navigator.pop(context);
                  },
                  child: const Text("Assign"),
                )
              ],
            );
          });
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F9),
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.table_bar),
            tooltip: "Table Management",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TableDashboardPage()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.receipt_long),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const OrderReportPage()),
              );
            },
          ),
        ],
        backgroundColor: Colors.deepPurpleAccent,
        title: const Text('Order Management'),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Food Menu'),
            Tab(text: 'Drink Menu'),
          ],
        ),
      ),
      body: Column(
        children: [
          if (currentOrder.isNotEmpty)
            Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.deepPurpleAccent,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4))
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Current Order ($totalItems items)",
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ...currentOrder.map((item) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                                child: Text(
                                    "${item.menuItem.name} x${item.quantity}",
                                    style: const TextStyle(color: Colors.white),
                                    overflow: TextOverflow.ellipsis)),
                            Text(
                                "Rs ${(item.menuItem.price * item.quantity).toStringAsFixed(2)}",
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                      )),
                  const Divider(color: Colors.white70),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Total:",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold)),
                      Text("Rs ${totalCost.toStringAsFixed(2)}",
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: showTableDialog,
                    icon: const Icon(Icons.table_restaurant),
                    label: const Text("Assign Table"),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orangeAccent),
                  )
                ],
              ),
            ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                FoodMenuPage(onAdd: addToOrder),
                DrinkMenuPage(onAdd: addToOrder),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ===================== FOOD MENU PAGE =====================
class FoodMenuPage extends StatefulWidget {
  final void Function(MenuItem, int) onAdd;
  const FoodMenuPage({required this.onAdd, super.key});

  @override
  State<FoodMenuPage> createState() => _FoodMenuPageState();
}

class _FoodMenuPageState extends State<FoodMenuPage> {
  List<MenuItem> _foods = [];
  bool _loading = true;

  final TextEditingController _foodSearchController = TextEditingController();
  String _foodSearchQuery = "";

  final List<MenuItem> _sampleFoods = [
    MenuItem(
        id: 1,
        name: "Chicken MoMo",
        price: 150,
        image:
            "https://enq69sdfnv7.exactdn.com/wp-content/uploads/2025/07/pork-momo-recipe.jpg"),
    MenuItem(
        id: 2,
        name: "Veg Chowmein",
        price: 120,
        image:
            "https://www.cookwithmanali.com/wp-content/uploads/2024/01/Veg-Chowmein-500x375.jpg"),
    MenuItem(
        id: 3,
        name: "Buff Thukpa",
        price: 180,
        image:
            "https://b.zmtcdn.com/data/dish_photos/85c/8346f3d1babadf2c19189bd76cede85c.jpg"),
    MenuItem(
        id: 4,
        name: "Fried Rice",
        price: 140,
        image:
            "https://therecipecritic.com/wp-content/uploads/2019/08/easy-fried-rice-4.jpg"),
  ];

  @override
  void initState() {
    super.initState();
    fetchFoods();
  }

  Future<void> fetchFoods() async {
    try {
      final response = await http.get(
          Uri.parse('https://restaurant.kutumbatech.com.np/api/MenuItem'),
          headers: {'Accept': 'application/json'});
      if (!mounted) return;
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data is List && data.isNotEmpty) {
          setState(() => _foods =
              data.map<MenuItem>((json) => MenuItem.fromJson(json)).toList());
        } else {
          setState(() => _foods = _sampleFoods);
        }
      } else {
        setState(() => _foods = _sampleFoods);
      }
    } catch (e) {
      debugPrint('Error fetching foods: $e');
      if (!mounted) return;
      setState(() => _foods = _sampleFoods);
    }
    if (!mounted) return;
    setState(() => _loading = false);
  }

  @override
  void dispose() {
    _foodSearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());

    final filteredFoods = _foods
        .where((food) =>
            food.name.toLowerCase().contains(_foodSearchQuery.toLowerCase()))
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _foodSearchController,
            decoration: InputDecoration(
              hintText: "Search food...",
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onChanged: (value) {
              if (!mounted) return;
              setState(() {
                _foodSearchQuery = value;
              });
            },
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.75),
            itemCount: filteredFoods.length,
            itemBuilder: (context, index) {
              final food = filteredFoods[index];
              return InkWell(
                onTap: () => showDialog(
                    context: context,
                    builder: (_) =>
                        QuantityDialog(menuItem: food, onAdd: widget.onAdd)),
                child: MenuCard(menuItem: food),
              );
            },
          ),
        )
      ],
    );
  }
}

// ===================== DRINK MENU PAGE =====================
class DrinkMenuPage extends StatefulWidget {
  final void Function(MenuItem, int) onAdd;
  const DrinkMenuPage({required this.onAdd, super.key});
  @override
  State<DrinkMenuPage> createState() => _DrinkMenuPageState();
}

class _DrinkMenuPageState extends State<DrinkMenuPage> {
  List<MenuItem> _drinks = [];
  bool _loading = true;

  final TextEditingController _drinkSearchController = TextEditingController();
  String _drinkSearchQuery = "";

  final List<MenuItem> _sampleDrinks = [
    MenuItem(
        id: 1,
        name: "Coca-Cola",
        price: 80,
        image:
            "https://www.shutterstock.com/image-photo/yogyakarta-indonesia-oct-142021-coca-600nw-2534402125.jpg"),
    MenuItem(
        id: 2,
        name: "Sprite",
        price: 70,
        image:
            "https://t3.ftcdn.net/jpg/02/86/26/86/360_F_286268644_FJxZ9RW8bXWWiaZgKajwnwEZ61ynkfOp.jpg"),
    MenuItem(
        id: 3,
        name: "Fanta",
        price: 70,
        image:
            "https://i.pinimg.com/736x/bb/eb/5c/bbeb5ca5255603dedfc4ec94be5df8b.jpg"),
    MenuItem(
        id: 4,
        name: "Cold Coffee",
        price: 150,
        image:
            "https://i.pinimg.com/736x/f0/65/5f/f0655f2737da76be9b4ac435c65e3d9b.jpg"),
  ];

  @override
  void initState() {
    super.initState();
    fetchDrinks();
  }

  Future<void> fetchDrinks() async {
    try {
      final response = await http.get(
          Uri.parse('https://restaurant.kutumbatech.com.np/api/DrinkItem'),
          headers: {'Accept': 'application/json'});
      if (!mounted) return;
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() => _drinks = (data as List)
            .map<MenuItem>((json) => MenuItem.fromJson(json))
            .toList());
      } else {
        setState(() => _drinks = _sampleDrinks);
      }
    } catch (e) {
      debugPrint('Error fetching drinks: $e');
      if (!mounted) return;
      setState(() => _drinks = _sampleDrinks);
    }
    if (!mounted) return;
    setState(() => _loading = false);
  }

  @override
  void dispose() {
    _drinkSearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());

    final filteredDrinks = _drinks
        .where((drink) =>
            drink.name.toLowerCase().contains(_drinkSearchQuery.toLowerCase()))
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _drinkSearchController,
            decoration: InputDecoration(
              hintText: "Search drink...",
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onChanged: (value) {
              if (!mounted) return;
              setState(() {
                _drinkSearchQuery = value;
              });
            },
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.75),
            itemCount: filteredDrinks.length,
            itemBuilder: (context, index) {
              final drink = filteredDrinks[index];
              return InkWell(
                onTap: () => showDialog(
                    context: context,
                    builder: (_) =>
                        QuantityDialog(menuItem: drink, onAdd: widget.onAdd)),
                child: MenuCard(menuItem: drink),
              );
            },
          ),
        )
      ],
    );
  }
}

// ===================== MENU CARD =====================
class MenuCard extends StatelessWidget {
  final MenuItem menuItem;
  const MenuCard({required this.menuItem, super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 4))
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.network(
                menuItem.image,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Center(child: Icon(Icons.broken_image)),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(menuItem.name,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text("Rs ${menuItem.price.toStringAsFixed(2)}",
                style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

// ===================== QUANTITY DIALOG =====================
class QuantityDialog extends StatefulWidget {
  final MenuItem menuItem;
  final void Function(MenuItem, int) onAdd;
  const QuantityDialog(
      {required this.menuItem, required this.onAdd, super.key});

  @override
  State<QuantityDialog> createState() => _QuantityDialogState();
}

class _QuantityDialogState extends State<QuantityDialog> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.menuItem.name),
      content: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
              onPressed: () {
                if (quantity > 1 && mounted) setState(() => quantity--);
              },
              icon: const Icon(Icons.remove)),
          Text(quantity.toString(), style: const TextStyle(fontSize: 18)),
          IconButton(
              onPressed: () {
                if (mounted) setState(() => quantity++);
              },
              icon: const Icon(Icons.add)),
        ],
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            widget.onAdd(widget.menuItem, quantity);
            Navigator.pop(context);
          },
          child: const Text("Add"),
        ),
      ],
    );
  }
}
