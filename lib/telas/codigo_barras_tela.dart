import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../dados/alimentos.dart';
import '../dados/banco.dart';
import '../externo/open_food_facts.dart';
import '../util/formato.dart';

/// Teste da fase 0 (doc 10): ler 20 produtos comprados e contar quantos vêm
/// do Open Food Facts com kcal e macros completos. Na fase 1 a leitura vai
/// para o registro de refeição, com o cadastro pelo rótulo (doc 06).
class CodigoBarrasTela extends StatefulWidget {
  const CodigoBarrasTela({super.key, required this.db});
  final Banco db;

  @override
  State<CodigoBarrasTela> createState() => _CodigoBarrasTelaState();
}

class _CodigoBarrasTelaState extends State<CodigoBarrasTela> {
  late final alimentos = RepositorioAlimentos(widget.db);
  final _off = OpenFoodFacts();
  final _camera = MobileScannerController(formats: const [
    BarcodeFormat.ean13,
    BarcodeFormat.ean8,
    BarcodeFormat.upcA,
    BarcodeFormat.upcE,
  ]);
  final _digitado = TextEditingController();
  String? _emConsulta;
  Alimento? _resultado;
  String? _mensagem;

  @override
  void dispose() {
    _camera.dispose();
    _digitado.dispose();
    super.dispose();
  }

  Future<void> _consultar(String codigo) async {
    codigo = codigo.trim();
    if (_emConsulta != null || codigo == _resultado?.codigoBarras) return;
    if (!codigoValido(codigo)) {
      setState(() => _mensagem = 'Código inválido: use de 8 a 14 dígitos.');
      return;
    }
    setState(() {
      _emConsulta = codigo;
      _mensagem = null;
    });
    try {
      var a = await alimentos.porCodigo(codigo);
      if (a == null) {
        final p = await _off.buscar(codigo);
        if (p != null) a = await alimentos.salvarDoOff(p);
      }
      setState(() {
        _resultado = a;
        _mensagem = a == null
            ? 'Código $codigo não está no Open Food Facts. O cadastro pelo '
                'rótulo entra na fase 1.'
            : null;
      });
    } catch (e) {
      setState(() => _mensagem = 'Não foi possível consultar ($e). Confira a internet.');
    } finally {
      if (mounted) setState(() => _emConsulta = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Código de barras'),
        bottom: _emConsulta == null
            ? null
            : const PreferredSize(
                preferredSize: Size.fromHeight(4),
                child: LinearProgressIndicator(semanticsLabel: 'Consultando')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            child: SizedBox(
              height: 240,
              child: Semantics(
                label: 'Câmera. Aponte para o código de barras da embalagem.',
                child: MobileScanner(
                  controller: _camera,
                  onDetect: (c) {
                    final v = c.barcodes.firstOrNull?.rawValue;
                    if (v != null) _consultar(v);
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _digitado,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Ou digite o código'),
                  onSubmitted: _consultar,
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: () => _consultar(_digitado.text),
                child: const Text('Buscar'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (_mensagem != null) Text(_mensagem!),
          if (_resultado != null) _CartaoProduto(a: _resultado!),
          const SizedBox(height: 24),
          StreamBuilder(
            stream: alimentos.observarContagemOff(),
            builder: (_, s) => Text(
              s.data == null
                  ? ''
                  : 'Produtos lidos: ${s.data!.total}. Com kcal e macros '
                      'completos: ${s.data!.completos}. Meta do teste: 20 produtos.',
              style: t.bodyMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}

class _CartaoProduto extends StatelessWidget {
  const _CartaoProduto({required this.a});
  final Alimento a;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final unidade = a.base == '100ml' ? '100 ml' : '100 g';
    String v(double? x, String u) => x == null ? 'falta' : '${decimal(x)} $u';
    final linhas = [
      ('Energia', v(a.kcal, 'kcal')),
      ('Proteína', v(a.proteinaG, 'g')),
      ('Carboidrato', v(a.carboidratoG, 'g')),
      ('Gordura', v(a.gorduraG, 'g')),
      ('Fibra', v(a.fibraG, 'g')),
      ('Sódio', v(a.sodioMg, 'mg')),
    ];
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(a.nome, style: t.titleMedium),
            Text(
              '${a.marca ?? 'Sem marca'} · ${a.codigoBarras} · Open Food Facts, '
              '${a.conferido ? 'conferido' : 'não conferido'}',
              style: t.bodySmall,
            ),
            const SizedBox(height: 8),
            Text(alimentoCompleto(a) ? 'Completo' : 'Incompleto: falta valor no rótulo',
                style: t.labelMedium),
            const SizedBox(height: 8),
            Text('Por $unidade', style: t.labelMedium),
            for (final (rotulo, valor) in linhas)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(children: [
                  Expanded(child: Text(rotulo)),
                  Text(valor, style: t.bodyLarge),
                ]),
              ),
          ],
        ),
      ),
    );
  }
}
