import 'package:flutter/material.dart';
import 'package:food_app/page/order_form.dart';

class OrderManagementPageWrapperContent extends StatefulWidget {
  final String tableName;

  const OrderManagementPageWrapperContent({
    required this.tableName,
    super.key,
  });

  @override
  State<OrderManagementPageWrapperContent> createState() =>
      _OrderManagementPageWrapperContentState();
}

class _OrderManagementPageWrapperContentState
    extends State<OrderManagementPageWrapperContent> {
  List<OrderItem> tableOrders = [];

  @override
  void initState() {
    super.initState();
    tableOrders = TableOrderStorage.getOrders(widget.tableName);
  }

  void onOrderUpdated(List<OrderItem> newOrders) {
    setState(() {
      tableOrders = newOrders;
      TableOrderStorage.assignOrderToTable(
        widget.tableName,
        newOrders,
        TableOrderStorage.getGuestCount(
            widget.tableName), // auto keep same guest count
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return OrderManagementPage(
      tableName: widget.tableName,
      existingOrders: tableOrders,
      onOrderUpdate: onOrderUpdated,
    );
  }
}
