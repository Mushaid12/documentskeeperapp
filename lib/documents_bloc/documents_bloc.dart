import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
//bloc here
import '../ProductModel/productModel.dart';
import '../database/dbHelper.dart';

part 'documents_event.dart';
part 'documents_state.dart';

class DocumentsBloc extends Bloc<DocumentsLoadingEvent, DocumentsState> {
  final dbHelper = DbHelper();
  DocumentsBloc() : super(DocumentsInitial()) {
    on<DocumentsLoadingEvent>((event, emit) {
      try{

      }
      catch(e){
        print(e);
      }

    });
  }
}
