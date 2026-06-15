import 'package:bloc/bloc.dart';
import 'package:flutter_pos_ti4a_2026/data/param/table_resto_param.dart';
import 'package:flutter_pos_ti4a_2026/data/repo/table_resto_repository.dart';
import 'package:flutter_pos_ti4a_2026/data/response/table_resto_response.dart';
import 'package:meta/meta.dart';

part 'create_table_resto_event.dart';
part 'create_table_resto_state.dart';

class CreateTableRestoBloc extends Bloc<CreateTableRestoEvent, CreateTableRestoState> {
  final TableRestoRepository tableRestoRepository = TableRestoRepository();

  CreateTableRestoBloc() : super(CreateTableRestoInitial()) {
    on<CreateTableRestoSubmitted>((event, emit) async {
      emit(CreateTableRestoLoading());
      try {
        final param = TableRestoParam(
          code: event.tableRestoParam.code,
          name: event.tableRestoParam.name,
          capacity: event.tableRestoParam.capacity,
        );
        TableRestoResponse response = await tableRestoRepository.addTableResto(param);
        emit(CreateTableRestoSuccess(response));
      } catch (e) {
        emit(CreateTableRestoError(e.toString()));
      }
    });
  }
}