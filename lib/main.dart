import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'providers/provedor_filmes.dart';
import 'providers/provedor_autenticacao.dart';
import 'providers/provedor_favoritos.dart';

import 'screens/tela_login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');
  await Hive.initFlutter();

  await Hive.openBox('users');
  await Hive.openBox('settings');
  await Hive.openBox('favoritos');

  runApp(const MeuAppFilmes());
}

class MeuAppFilmes extends StatelessWidget {
  const MeuAppFilmes({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProvedorFilmes()),
        ChangeNotifierProvider(create: (_) => ProvedorAutenticacao()),
        ChangeNotifierProvider(create: (_) => ProvedorFavoritos()),
      ],
      child: MaterialApp(
        title: 'MegaFilmes',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          primarySwatch: Colors.red,
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFF121212),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF1F1F1F),
            elevation: 0,
          ),
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.red,
            brightness: Brightness.dark,
          ),
        ),
        home: const TelaLogin(),
      ),
    );
  }
}
