import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import 'package:e_commerce/features/personalization/models/user_model.dart';

class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Save a new user's details in Firestore
  Future<void> saveUserRecord(UserModel user) async {
    try {
      await _db.collection('Users').doc(user.id).set(user.toJson());
    } on FirebaseException catch (_) {
      throw 'Could not save your details. Please try again.';
    } catch (_) {
      throw 'Something went wrong. Please try again.';
    }
  }
}