import 'package:flutter/material.dart';
import 'package:projct1/model/modledb.dart';

class ControlAcount {
  final AccountModel _account = AccountModel();

  creatrAcount(Map<String, dynamic> data) async {
    print(data);
    String text = await _account.newAccount(data);
    switch (text) {
      case "تم انشاء الحساب ":
        return {
          'title': 'نجاح',
          'content': 'تم انشاء الحساب بنجاح',
          "icon": Icons.check,
          'goto': 'login',
          'val': 1,
        };
        // ignore: dead_code
        break;
      case 'الحساب موجود':
        return {
          'title': "خطأ",
          "content": "الحساب موجود",
          "icon": Icons.error_outline,
          'goto': "creatAc",
          'val': 0,
        };
        // ignore: dead_code
        break;
      default:
        print(text);
    }
  }

  login(Map<String, dynamic> data) async {
    String text = await _account.getAcco(data);
    switch (text) {
      case "اهلا بك ايها العميل":
        return {
          'title': "تم ",
          "content": "اهلا بك ايها العميل",
          "icon": Icons.check,
          'goto': "login",

          'val': 1,
        };
      case "رقم الهاتف او الايميل او كلمة السر غير صحيحة":
        return {
          'title': "خطا",
          "content": "رقم الهاتف او الايميل او كلمة السر غير صحيحة",
          "icon": Icons.error_rounded,
          //  'goto': "home",
          'val': 0,
        };
      default:
        print(text);
    }
  }

  fPassword(data) async {
    var text = await _account.updateDataCustomPasswordModel(data);
    switch (text) {
      case "تم تعديل كلمة المرور بنجاح":
        return {
          'title': "نجاح ",
          "content": text,
          "icon": Icons.check,
          'goto': "login",
          'val': 1,
        };
      case "الحساب غير موجود":
        return {
          'title': "خطا",
          "content": text,
          "icon": Icons.error_rounded,

          'val': 0,
        };

      default:
        return {
          'title': "  خطا في قاعدة البانات",
          "content": text,
          "icon": Icons.error_rounded,

          'val': 0,
        };
    }
  }
}
