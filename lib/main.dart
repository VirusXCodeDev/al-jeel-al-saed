import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/cubits/localization/localization_cubit.dart';
import 'core/helpers/initializer.dart';
import 'core/localizations/generated/l10n.dart';
import 'core/routes/app_pages.dart';
import 'core/services/localization_service.dart';
import 'core/theme/light_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppInitializer.initialize();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: false,
      child: BlocProvider(
        create: (_) => LocalizationCubit(LocalizationService()),
        child: BlocBuilder<LocalizationCubit, Locale>(
          builder: (context, locale) {
            return MaterialApp.router(
              title: 'الجيل الصاعد',
              debugShowCheckedModeBanner: false,
              theme: LightTheme.theme,
              themeMode: ThemeMode.light,
              routerConfig: router,
              locale: locale,
              supportedLocales: S.delegate.supportedLocales,
              localizationsDelegates: const [
                S.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
              ],
            );
          },
        ),
      ),
    );
  }
}
