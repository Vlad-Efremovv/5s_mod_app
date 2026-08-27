import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class FirebasePush {
  static late FirebaseMessaging messaging;
  static late String token;

  Future<void> initialize() async {
    try {
      await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: "",
          appId: "",
          messagingSenderId: "",
          projectId: "",
        ),
      );

      messaging = FirebaseMessaging.instance;

      NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        badge: true,
        provisional: false,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        try {
          token = (await messaging.getToken()).toString();
        } catch (e) {
          token = "";
        }

        print("Firebase.initializeApp " + token);

        FirebaseMessaging.onMessage.listen((RemoteMessage info) {
          print("* == onMessage == *");
          print(info.data);
        });
      }
      FirebaseMessaging.onBackgroundMessage(
          _firebaseMessagingBackgroundHandler);
    } catch (e) {}
  }
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  return;
}
