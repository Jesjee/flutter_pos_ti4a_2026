part of 'create_table_resto_bloc.dart';

@immutable
sealed class CreateTableRestoEvent {}

class CreateTableRestoSubmitted extends CreateTableRestoEvent {
  final TableRestoParam tableRestoParam;
  CreateTableRestoSubmitted(this.tableRestoParam);
}