import 'package:Caasi_mobprog_4A/screens/home_screen.dart';
import 'package:Caasi_mobprog_4A/screens/newsfeed_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color brandAqua = Color(0xFF0891B2);

    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "CaasiFYP",
          theme: ThemeData(
            primaryColor: brandAqua,
            scaffoldBackgroundColor: const Color(0xFFF0FDFA),
            useMaterial3: true,
            colorScheme: const ColorScheme(
              brightness: Brightness.light,
              primary: Color(0xFF06B6D4),
              onPrimary: Color(0xFF042F2E),
              secondary: Color(0xFF0F766E),
              onSecondary: Color(0xFFECFEFF),
              error: Color(0xFFE11D48),
              onError: Colors.white,
              surface: Color(0xFFCFFAFE),
              onSurface: Color(0xFF042F2E),
            ),
          ),
          initialRoute: "/home",
          routes: {
            "/newsfeed": (context) => const NewsfeedScreen(),
            "/home": (context) => const HomeScreen(),
          },
        );
      },
    );
  }
}
