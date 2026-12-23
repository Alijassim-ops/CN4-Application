CN4 - مشروع Flutter

اسم مجلد المشروع عند فك الضغط: cn4_final
اسم حزمة Dart في pubspec.yaml: cn4 (لا تغيّره؛ تُستخدم package:cn4 في imports).

التنقل بين الصفحات:
- يستخدم المشروع Navigator.push مع MaterialPageRoute.
- الرجوع يستخدم Navigator.pop.
- لا توجد named routes أو routes map داخل MaterialApp.

المكتبات الخارجية المستخدمة فقط لما يحتاجه المشروع:
- firebase_core
- firebase_auth
- cloud_firestore
- http
أما Flutter Material فهي من Flutter SDK.

API:
أضف WeatherAPI key في lib/config/api_config.dart.

Firebase:
يحتاج المشروع ربط Firebase الخاص بك باستخدام FlutterFire CLI، ثم تهيئة Firebase في main.dart بملف firebase_options.dart، وإنشاء حساب ممثل المرحلة وتعيين UID في firebase/firestore.rules.

تشغيله على Android Emulator:
من مجلد cn4_final نفّذ:
flutter pub get
flutter run

لم يتم إنشاء APK. مجلد android وGradle موجودان لأن Flutter يحتاجهما لتشغيل التطبيق على Android Emulator.
