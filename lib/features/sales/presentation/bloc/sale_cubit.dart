import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/features/sales/domain/entity/sale.dart';
import 'package:stockscan/features/sales/domain/usecase/add_sale_usecase.dart';
import 'package:stockscan/features/sales/domain/usecase/delet_sale_usecase.dart';
import 'package:stockscan/features/sales/domain/usecase/get_sale_usecase.dart';
import 'package:stockscan/features/sales/domain/usecase/update_sale_usecase.dart';

class SaleCubit extends Cubit<SaleState> {
  SaleCubit({
    required this.getSaleUsecase,
    required this.addSaleUsecase,
    required this.deletSaleUsecase,
    required this.updateSaleUsecase,
  }) : super(SaleState(loading: false, error: '', sales: []));
  final GetSaleUsecase getSaleUsecase;
  final AddSaleUsecase addSaleUsecase;
  final DeletSaleUsecase deletSaleUsecase;
  final UpdateSaleUsecase updateSaleUsecase;

  Future<void> getSale() async {
    emit(state.copyWith(loading: true));
    final result = await getSaleUsecase();
    result.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (r) => emit(state.copyWith(loading: false, sales: r)),
    );
  }

  Future<void> addSale(Sale sale) async {
    emit(state.copyWith(loading: true));
    final result = await addSaleUsecase(sale);
    result.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (r) => emit(state.copyWith(loading: false, sales: [...state.sales, r])),
    );
  }

  Future<void> updateSale(Sale sale) async {
    emit(state.copyWith(loading: true));
    final result = await updateSaleUsecase(sale);
    result.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (r) => emit(
        state.copyWith(
          loading: false,
          sales: state.sales.map((e) {
            if (e.id == r.id) {
              return r;
            }
            return e;
          }).toList(),
        ),
      ),
    );
  }

  Future<void> deletSale(Sale sale) async {
    emit(state.copyWith(loading: true));
    final result = await deletSaleUsecase(sale);
    result.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (r) => emit(
        state.copyWith(
          loading: false,
          sales: state.sales.where((element) => element.id != r.id).toList(),
        ),
      ),
    );
  }
}

class SaleState {
  final bool loading;
  final List<Sale> sales;
  final String error;

  new({required this.loading, required this.sales, required this.error});
  SaleState copyWith({bool? loading, List<Sale>? sales, String? error}) {
    return SaleState(
      loading: loading ?? this.loading,
      sales: sales ?? this.sales,
      error: error ?? this.error,
    );
  }
}

class SaleTotal extends Cubit<double> {
  new() : super(0);

  void settTotal(double total) {
    emit(total);
  }

  void reset() {
    emit(0);
  }
}
