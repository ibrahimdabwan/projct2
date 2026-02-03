import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Mydb {
  static Database? _db;

  Mydb() {
    db;
  }

  // Mydb() {
  //   db;
  // }
  Future<Database?> get db async {
    _db ??= await intialDb();
    return _db;
  }

  Future<Database?> intialDb() async {
    String databasepath = await getDatabasesPath();
    String path = join(databasepath, 'conveyance.db');

    try {
      Database mydb = await openDatabase(
        path,
        onCreate: _onCreate,
        version: 1,
        onUpgrade: _onUpgrade,
      );
      return mydb;
    } catch (e) {
      print("خطا في انشاء قاعدة البيانات =>${e.toString()}");
    }
    return null;
  }

  _onCreate(Database db, int version) async {
    await db
        .execute('''CREATE TABLE clients(
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          phone TEXT NOT NULL UNIQUE ,
          email TEXT NOT NULL UNIQUE,
          name TEXT NOT NULL,
          password TEXT NOT NULL,
          type TEXT NOT NULL)
          ''')
        .then((value) {
          print('تم انشاء الجدول بنجاح');
        })
        .catchError((e) {
          print('فشل في انشاء الجدول =>$e');
        });
  }   

  // ignore: non_constant_identifier_names
  Future<int> accountIsThere(Map<String, dynamic> data) async {
    try {
      Database? mydb = await db;
      var row = await mydb!.rawQuery('''
      SELECT * FROM clients WHERE phone='${data["phone"]}' OR email='${data["email"]}' AND password='${data['password']}'
      ''');
      var row2 = await mydb.rawQuery('''
SELECT * FROM clients 
''');

      if (row.isNotEmpty) {
        return row.length;
      } else {
        return 0;
      }
      // .then((val) {
      //   print("vallllllllll=>${val.length}");
      //   return val.length;
      // });
    } catch (e) {
      print("error==========>${e.toString()}");
      return 0;
    }
  }

  //   Future<List?> accountIsThere1(Map data) async {
  //     try {
  //       Database? mydb = await db;
  //        List row = await mydb!.rawQuery('''
  // SELECT * FROM clients WHERE phone='${data["phone"]}' OR email='${data["email"]} AND password='${data['password']}'
  // ''');
  //       if (row.isNotEmpty) {
  //         return row;
  //       } else {
  //         return null;
  //       }
  //       // .then((val) {
  //       //   print("vallllllllll=>${val.length}");
  //       //   return val.length;
  //       // });
  //     } catch (e) {
  //       print("error=>${e.toString()}");
  //       return null;
  //     }
  //   }

  //select data custom
  readDataCuston({String sql = "SELECT * FROM clients", Map? data}) async {
    try {
      Database? mydb = await db;
      List<Map> response = await mydb!.rawQuery(sql);

      return response;
    } catch (e) {
      throw Exception('المستخدم غير موجود او كلمة السر غير صحيحه');
    }
  }

  //insert data custom

  Future<int> insertDataCustom(Map<String, dynamic> data) async {
    try {
      Database? mydb = await db;
      int id = await mydb!.insert('clients', data);
      print("id --------------------------$id");
      return id;
    } catch (e) {
      print("eroor===>${e.toString()}");
      return 0;
    }
  }

  //Update data custom
  updateDataCustom(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawUpdate(sql);
    return response;
  }

  updateDataCustomPassword(data) async {
    Database? mydb = await db;
    try {
      var res = await mydb!.rawQuery(
        "SELECT id FROM clients WHERE email='${data["email"]}' OR phone='${data["phone"]}'    ",
      );
      int response = 0;
      if (res.length > 0) {
        response = await mydb!.rawUpdate(
          "UPDATE clients SET password ='${data["password"]}' WHERE email='${data["email"]}' OR password='${data["password"]}'",
        );
        return response;
      }
      return response;
    } catch (e) {
      print("erooor => ${e.toString()}");
      return "erooor => ${e.toString()}";
    }
  }

  //Delete data custom
  deleteDataCustom(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawDelete(sql);
    return response;
  }

  _onUpgrade(Database db, int oldversion, int newversion) async {
    print("upgrade--------------");
    await db
        .execute('''CREATE TABLE clients(
          id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
          phone TEXT NOT NULL UNIQUE ,
          email TEXT NOT NULL UNIQUE,
          name TEXT NOT NULL,
          password TEXT NOT NULL,/
          type TEXT NOT NULL)
          ''')
        .then((value) {
          print('تم انشاء الجدول بنجاح');
        })
        .catchError((e) {
          print('فشل في انشاء الجدول =>$e');
        });
  }
}
