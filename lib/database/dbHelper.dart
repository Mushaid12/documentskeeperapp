import 'package:documents_keeper/ProductModel/productModel.dart';
import 'package:http/http.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class DbHelper {
  static Database? _db;

  Future<Database> get getDb async {
     if(_db != null){
      return _db!;
     }
     else{
       return initDb();
     }
  }
  Future<Database> initDb() async{
    String dbPath = await getDatabasesPath();
    dbPath = join(dbPath, "dcouments.db");
    return await openDatabase(dbPath,
    version:1,
    onCreate: (db, version) async{
      await db.execute('''CREATE TABLE documents(id INTEGER PRIMARY KEY AUTOINCREMENT,
      documentName TEXT,
      document_des TEXT,
      document_img_path TEXT
      )''');
    });
  }
  Future<int> insertDocuments(ProductModel productModel) async{
    Database db = await getDb;
    return await db.insert('documents', productModel.toMap());
  }
  Future<List> getDocuments() async{
    Database db = await getDb;
    final List<Map<String, dynamic>> maps = await db.query("documents");
    return List.generate(maps.length, (index) => ProductModel.fromMap(maps[index])).toList();
  }


}
