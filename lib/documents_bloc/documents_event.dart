part of 'documents_bloc.dart';

@immutable
abstract class DocumentsEvent extends Equatable{}
final class DocumentsLoadingEvent extends DocumentsEvent{
  @override
  List<Object?> get props => [];
}
