import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stockscan/features/sale_item/domain/entity/sale_item.dart';
import 'package:stockscan/features/sale_item/domain/usecase/usecase/add_sale_item_usecase.dart';
import 'package:stockscan/features/sale_item/domain/usecase/usecase/delet_sale_item_usecase.dart';
import 'package:stockscan/features/sale_item/domain/usecase/usecase/get_sale_item_usecase.dart';
import 'package:stockscan/features/sale_item/domain/usecase/usecase/update_sale_item_usecase.dart';

class SaleItemCubit extends Cubit<SaleItemState> {
  SaleItemCubit({
    required this.getSaleItemUsecase,
    required this.addSaleItemUsecase,
    required this.deletSaleItemUsecase,
    required this.updateSaleItemUsecase,
  }) : super(SaleItemState(loading: false, error: '', saleItemes: []));
  final GetSaleItemUsecase getSaleItemUsecase;
  final AddSaleItemUsecase addSaleItemUsecase;
  final DeletSaleItemUsecase deletSaleItemUsecase;
  final UpdateSaleItemUsecase updateSaleItemUsecase;
  Future<void> getSaleItem() async {
    emit(state.copyWith(loading: true));
    final result = await getSaleItemUsecase();
    result.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (r) => emit(state.copyWith(loading: false, saleItemes: r)),
    );
  }

  Future<void> addSaleItem(SaleItem saleItem) async {
    emit(state.copyWith(loading: true));
    final result = await addSaleItemUsecase(saleItem);
    result.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (r) => emit(
        state.copyWith(loading: false, saleItemes: [...state.saleItemes, r]),
      ),
    );
  }

  Future<void> updateSaleItem(SaleItem saleItem) async {
    emit(state.copyWith(loading: true));
    final result = await updateSaleItemUsecase(saleItem);
    result.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (r) => emit(
        state.copyWith(
          loading: false,
          saleItemes: state.saleItemes.map((e) {
            if (e.id == r.id) {
              return r;
            }
            return e;
          }).toList(),
        ),
      ),
    );
  }

  Future<void> deletSale(SaleItem saleItem) async {
    emit(state.copyWith(loading: true));
    final result = await deletSaleItemUsecase(saleItem);
    result.fold(
      (l) => emit(state.copyWith(loading: false, error: l.message)),
      (r) => emit(
        state.copyWith(
          loading: false,
          saleItemes: state.saleItemes
              .where((element) => element.id != r.id)
              .toList(),
        ),
      ),
    );
  }
}

class SaleItemState {
  final bool loading;
  final List<SaleItem> saleItemes;
  final String error;

  new({required this.loading, required this.saleItemes, required this.error});
  SaleItemState copyWith({
    bool? loading,
    List<SaleItem>? saleItemes,
    String? error,
  }) {
    return SaleItemState(
      loading: loading ?? this.loading,
      saleItemes: saleItemes ?? this.saleItemes,
      error: error ?? this.error,
    );
  }
}

class ListSaleItemes extends Cubit<List<SaleItem>> {
  new() : super([]);
  void reset() {
    emit([]);
  }

  void addSaleItem(SaleItem saleItem) {
    emit([...state, saleItem]);
  }

  void deletSaleItem(SaleItem saleItem) {
    final saleItems = state
        .where((element) => element.id != saleItem.id)
        .toList();
    emit(saleItems);
  }

  Future<void> updateSaleItem(SaleItem saleItem) async {
    final saleItems = state.map((element) {
      if (element.id == saleItem.id) {
        return saleItem;
      }
      return element;
    }).toList();
    emit(saleItems);
  }
}
