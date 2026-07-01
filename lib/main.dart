import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'di/service_locator.dart';

import 'app.dart';
import 'firebase_options.dart';    

// TODO(codelab user): Get API key
const clientId = '752925880014-oo3jaa1g1g2p8nm5a1nbdo16114ffu0g.apps.googleusercontent.com';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
    setupLocator(); // add this line
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp(clientId: clientId));
}
