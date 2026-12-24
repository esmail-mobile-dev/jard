import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/index_cubuit.dart';
import 'package:stockscan/features/category/presentation/page/inventory_screen.dart';
import 'package:stockscan/features/products/presentation/page/sales_screen.dart';
import 'package:stockscan/features/sales/presentation/page/sales_history.dart';

class MainScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Widget> widgets = [SalesScreen(), SalesHistory(), InventoryScreen()];
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<Indexcubit, int>(
      builder: (context, state) => Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: state,
          onTap: (value) {
            context.read<Indexcubit>().changeIndex(value);
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.point_of_sale),
              label: context.tr.sales,
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_outlined),
              label: context.tr.salesHistory,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.production_quantity_limits),
              label: context.tr.inventory,
            ),
          ],
        ),
        body: widgets[state],
      ),
    );
  }
}
