import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_application_7/firebase_options.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_storage/get_storage.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> setup() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //----------------------------------------------------------------------------
  await dotenv.load(fileName: ".env");
  //----------------------------------------------------------------------------
  await Supabase.initialize(
    url: dotenv.env['url_supabase'].toString(),
    anonKey: dotenv.env['key_supabase'].toString(),
  );
  //----------------------------------------------------------------------------
  await GetStorage.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  try {
    await OneSignal.initialize("fb7658ac-ccd1-4858-8292-0f3475c2b949");
    await OneSignal.Notifications.requestPermission(true);
  } catch (error) {
    print("Error initializing OneSignal: $error");
  }

  //----------------------------------------------------------------------------
  // await EasyNotifications.initialize();
}
