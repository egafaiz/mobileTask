import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:xxiapp/app/routes/app_pages.dart';
import 'package:xxiapp/app/theme/app_colors.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Theater App',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(Brightness.light),
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    );
  }

  // Konfigurasi Tema Aplikasi
  ThemeData _buildTheme(Brightness brightness) {
    var baseTheme = ThemeData(brightness: brightness);
    const darkBlue = AppColors.primaryDark;
    const gradientStart = AppColors.gradientStart;
    const gradientEnd = AppColors.gradientEnd;

    return baseTheme.copyWith(
      textTheme: GoogleFonts.interTextTheme(baseTheme.textTheme),
      scaffoldBackgroundColor: brightness == Brightness.dark ? darkBlue : AppColors.lightBg,
      
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: brightness == Brightness.dark ? darkBlue.withOpacity(0.5) : Colors.white,
        hintStyle: TextStyle(color: Colors.grey[400]),
        iconColor: Colors.grey[400],
        prefixIconColor: Colors.grey[400],
        suffixIconColor: Colors.grey[400],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: gradientStart, width: 2),
        ),
      ),
      
      expansionTileTheme: ExpansionTileThemeData(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        iconColor: gradientStart,
        collapsedIconColor: Colors.black87,
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.lightBg,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        titleTextStyle: GoogleFonts.inter(
          color: Colors.black87,
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
      ),
    );
  }
}
