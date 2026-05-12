import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dacs3_1/common/services/storage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';

import 'firebase_options.dart';

class Global{
  static late StorageService storageService;

  static Future init() async{
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    // await FirebaseAuth.instance.useAuthEmulator('172.20.10.2', 9099);
    // FirebaseFirestore.instance.useFirestoreEmulator('172.20.10.2', 8080);
    storageService = await StorageService();
    await storageService.init();
  }
}