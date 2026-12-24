import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/core/index_cubuit.dart';
import 'package:stockscan/core/injection_conatiiner.dart';
import 'package:stockscan/core/local_lang.dart';
import 'package:stockscan/core/theme/app_theme.dart';
import 'package:stockscan/features/category/presentation/bloc/category_cubit.dart';
import 'package:stockscan/features/products/presentation/bloc/products_cubit.dart';
import 'package:stockscan/features/sale_item/presentation/bloc/sale_item_cubit.dart';
import 'package:stockscan/features/sales/presentation/bloc/sale_cubit.dart';
import 'package:stockscan/main_screen.dart';
import 'package:stockscan/translate/app_localizations.dart';
// ignore: depend_on_referenced_packages
import 'package:material_ui/material_ui.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialInjection();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<CategoryCubit>()..getCategory()),
        BlocProvider(create: (context) => sl<ProductsCubit>()..getProducts()),
        BlocProvider(create: (context) => sl<SaleCubit>()..getSale()),
        BlocProvider(create: (context) => sl<SaleItemCubit>()..getSaleItem()),
        BlocProvider(create: (context) => Indexcubit()),
        BlocProvider(create: (context) => ListSaleItemes()),
        BlocProvider(create: (context) => SaleTotal()),
        BlocProvider(create: (context) => sl<LocaleCubit>()),
      ],
      child: BlocBuilder<LocaleCubit, Locale>(
        builder: (context, local) => MaterialApp(
          debugShowCheckedModeBanner: false,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          locale: local,
          title: 'Flutter Demo',
          theme: AppTheme.light,
          themeMode: ThemeMode.light,
          home: const MainScreen(),
        ),
      ),
    );
  }
}
