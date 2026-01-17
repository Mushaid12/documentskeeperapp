part of 'documents_bloc.dart';

@immutable
abstract class DocumentsState extends Equatable  {}

final class DocumentsInitial extends DocumentsState {
  @override
  List<Object?> get props => [];
}
 final class DocumentsLoading extends DocumentsState{
  @override
  List<Object?> get props => [];
}
final class DocumentsLoaded extends DocumentsState{
  @override
  final List<ProductModel> products;
  DocumentsLoaded(this.products);
  List<Object?> get props => [products];
}
final class DocumentsError extends DocumentsState{
  String errorMessage;
  DocumentsError(this.errorMessage);
  @override
  List<Object?> get props => [errorMessage];
}

