import 'package:material_ui/material_ui.dart';
import '../tema.dart';
import 'comum.dart';

/// Política de privacidade local, exigida pelo Health Connect (doc 05).
/// O Health Connect abre o app por ela pelo atalho "ViewPermissionUsageActivity".
class PrivacidadeTela extends StatelessWidget {
  const PrivacidadeTela({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Privacidade')),
        body: LaminaDeVidro(child: const SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(Espaco.x4),
            child: Text(
              'O Escalada guarda seus dados só neste aparelho, num banco cifrado '
              'com uma chave do Android Keystore. Não há conta, servidor, '
              'anúncios nem coleta de uso.\n\n'
              'Health Connect: o app grava peso, % de gordura, refeições (calorias '
              'e macros, desligável em Ajustes), treinos e água, e lê peso, % de '
              'gordura, água, passos e sono de outros apps. Ele ignora o que ele '
              'mesmo gravou e mostra de qual app veio cada medida importada. Você pode revogar cada permissão '
              'a qualquer momento nas configurações do Health Connect.\n\n'
              'Backup: só é gerado quando você pede, cifrado com a sua senha, e '
              'vai para o lugar que você escolher.\n\n'
              'Internet: usada só para consultar código de barras no Open Food '
              'Facts e para procurar versão nova do app. Sai apenas o código de '
              'barras.\n\n'
              'Câmera: o código de barras e a foto da tabela nutricional são lidos '
              'no próprio aparelho, e a foto é apagada depois da leitura. O envio '
              'de métricas de uso da biblioteca de leitura (ML Kit, do Google) '
              'está desligado.',
            ),
          ),
        )),
      );
}
