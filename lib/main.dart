import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'dados/banco.dart';
import 'dados/catalogo.dart';
import 'dados/chave_banco.dart';
import 'telas/boas_vindas_tela.dart';
import 'telas/bloqueio.dart';
import 'telas/inicio_tela.dart';
import 'tema.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Widget inicio;
  try {
    final db = Banco.cifrado(await ChaveBanco.obter());
    // Abre já, para um erro de chave aparecer aqui e não na primeira consulta.
    await db.customSelect('SELECT 1').get();
    // Primeira abertura ou catálogo novo no APK: grava a TACO no banco.
    await Catalogo(db).garantir(rootBundle.loadString);
    modoTema.value = temaDe(await db.lerMeta(chaveTema));
    minutosBloqueio.value = bloqueioDe(await db.lerMeta(chaveBloqueio));
    inicio = await BoasVindasTela.mostrar(db)
        ? BoasVindasTela(db: db, depois: (_) => PrincipalTela(db: db))
        : PrincipalTela(db: db);
  } catch (e) {
    inicio = _FalhaAoAbrir(mensagem: '$e');
  }
  runApp(EscaladaApp(inicio: inicio));
}

class EscaladaApp extends StatelessWidget {
  const EscaladaApp({super.key, required this.inicio});
  final Widget inicio;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
        valueListenable: modoTema,
        builder: (context, modo, _) => MaterialApp(
          title: 'Escalada',
          theme: temaClaro(),
          darkTheme: temaEscuro(),
          themeMode: modo,
          locale: const Locale('pt', 'BR'),
          supportedLocales: const [Locale('pt', 'BR')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: inicio,
          builder: (context, child) => TravaDoApp(child: child!),
        ),
      );
}

class _FalhaAoAbrir extends StatelessWidget {
  const _FalhaAoAbrir({required this.mensagem});
  final String mensagem;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Escalada')),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(Espaco.x4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Não foi possível abrir os dados',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: Espaco.x3),
                SelectableText(mensagem),
              ],
            ),
          ),
        ),
      );
}
