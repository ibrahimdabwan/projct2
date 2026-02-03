import 'package:projct1/repostery/mydb.dart';

class AccountModel {
  Mydb db = Mydb();

  getAccount(data) async {
    return await db.accountIsThere(data);
  }

  newAccount(Map<String, dynamic> data) async {
    try {
      // if (await getAccount(data) > 0) {

      if (await db.insertDataCustom(data) > 0) {
        // print(' hhhhhhhhhhhhhhh=>');
        return "تم انشاء الحساب بنجاح";
      } else {
        return 'الحساب موجود';
      }
    } catch (e) {
      return "حصلت مشكله في انساء الحساب=>${e.toString()}";
    }
  }

  Future<String> getAcco(Map<String, dynamic> data) async {
    try {
      int row = await db.accountIsThere(data);
      if (row > 0) {
        return "اهلا بك ايها العميل";
      } else {
        return "رقم الهاتف او الايميل او كلمة السر غير صحيحة";
      }

      // if (row !=null) {
      //   if (row['type'].) {
      //     return "اهلا بك ايها المدير ${row['name']}";
      //   } else if (row?['type'] == 'custom') {
      //     return "اهلا بك ايها العميل  ${row['name']}";
      //   }
      // } else {
      //   return "رقم الهاتف او الايميل او كلمة السر غير صحيحة";
      // }
    } catch (e) {
      return "error${e.toString()}";
    }
  }

  Future<String> updateDataCustomPasswordModel(data) async {
    try {
      var r = await db.updateDataCustomPassword(data);
      if (r > 0)
        return "تم تعديل كلمة المرور بنجاح";
      else if (r == 0)
        return "الحساب غير موجود";
    } catch (e) {
      return "${e.toString()}";
    }
    return "";
  }
}
