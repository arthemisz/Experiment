import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'providers/wallet_provider.dart';
import 'screens/login_screen.dart';
import 'theme/colors.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const TelebirrApp());
}

class TelebirrApp extends StatelessWidget {
  const TelebirrApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WalletProvider()),
      ],
      child: MaterialApp(
        title: 'telebirr',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          primaryColor: TelebirrColors.primaryBlue,
          scaffoldBackgroundColor: TelebirrColors.background,
          colorScheme: ColorScheme.fromSeed(
            seedColor: TelebirrColors.primaryBlue,
            primary: TelebirrColors.primaryBlue,
            secondary: TelebirrColors.accentGreen,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: TelebirrColors.textDark,
            centerTitle: true,
            elevation: 0,
          ),
        ),
        home: const LoginScreen(),
      ),
    );
  }
}
