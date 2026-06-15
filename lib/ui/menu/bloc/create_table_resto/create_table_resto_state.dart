part of 'create_table_resto_bloc.dart';

@immutable
sealed class CreateTableRestoState {}

class CreateTableRestoInitial extends CreateTableRestoState {}

class CreateTableRestoLoading extends CreateTableRestoState {}

class CreateTableRestoSuccess extends CreateTableRestoState {
  final TableRestoResponse tableRestoResponse;
  CreateTableRestoSuccess(this.tableRestoResponse);
}

class CreateTableRestoError extends CreateTableRestoState {
  final String message;
  CreateTableRestoError(this.message);
}