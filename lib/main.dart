import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:lean_production/ui/common/routes/pages.dart';
import 'package:lean_production/ui/common/values/colors.dart';
import 'package:permission_handler/permission_handler.dart';

import 'farebase.dart';
import 'global.dart';
import 'ui/common/style/size_text.dart';

/**
 * va.efremov
 *
 * todo если камера на айфонке не прокает то настрой файлы IOS папки
 *
 * todo сделать лоудер пока файл грузится
 *
 * todo AttendancePage пока месяц переворачивается надо делать такой же лоудер как и  при газрузке файлов
 *
 * уведы на айфон не настроены
 */

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  WidgetsFlutterBinding.ensureInitialized();

  await Global.init();

  await initializeDateFormatting('ru', null);
  await FirebasePush().initialize();

  ByteData data = await PlatformAssetBundle().load('');
  SecurityContext.defaultContext
      .setTrustedCertificatesBytes(data.buffer.asUint8List());

  await requestPermission(Permission.storage);
  await requestPermission(Permission.camera);
  await requestPermission(Permission.notification);

  isTablet();
  FlutterNativeSplash.remove();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [...AppPages.allBlocProviders(context)],
      child: ScreenUtilInit(
        minTextAdapt: true,
        designSize: const Size(360, 690),
        builder: (context, child) => MaterialApp(
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en'), Locale('ru')],
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
              appBarTheme: AppBarTheme(
                backgroundColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                titleTextStyle: TextStyle(
                  fontSize: getTextSize(25),
                  color: Colors.black,
                ),
              ),
              textSelectionTheme: TextSelectionThemeData(
                  cursorColor: AppColors.mainKsc,
                  selectionColor: AppColors.mainKsc.withOpacity(.5),
                  selectionHandleColor: AppColors.mainKsc),
              inputDecorationTheme:
                  const InputDecorationTheme(border: InputBorder.none),
              brightness: Brightness.light,
              primaryColor: AppColors.mainKsc,
              scaffoldBackgroundColor: AppColors.background,
              fontFamily: 'Montserrat'),
          onGenerateRoute: AppPages.generateRouteSettings,
        ),
      ),
    );
  }
}

// выдача уведомлений на разрешения
Future<bool> requestPermission(Permission permission) async {
  if (await permission.isGranted) {
    return true;
  } else {
    var result = await permission.request();
    if (result == PermissionStatus.granted) {
      return true;
    }
  }
  return false;
}

// использовался для определения устройства (планшет теха)
void isTablet() {
  // var size = WidgetsBinding.instance.window.physicalSize /
  //     WidgetsBinding.instance.window.devicePixelRatio;

  // if (sqrt(size.width + size.height) >= 40) {
  //   SystemChrome.setPreferredOrientations([
  //     DeviceOrientation.portraitUp,
  //     DeviceOrientation.portraitDown,
  //     DeviceOrientation.landscapeLeft,
  //     DeviceOrientation.landscapeRight,
  //   ]);
  //   //print('Table');
  //   Global.storageService.setString("typeDevice", "Table");
  // } else {
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  //print('Mobile');

  Global.storageService.setString("typeDevice", "Mobile");
  //}
}
