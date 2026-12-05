import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../dados/alimentos.dart';
import '../dados/banco.dart';
import '../externo/open_food_facts.dart';
import '../util/formato.dart';
import 'adicionar_alimento_tela.dart';
import '../tema.dart';
import 'comum.dart';

/// Leitura de código de barras (doc 06): base local, depois Open Food Facts,
/// depois cadastro pelo rótulo. Com [escolher], devolve o alimento para o
/// registro de refeição; sem, é o teste da fase 0 (doc 10), que conta quantos
/// produtos vêm com kcal e macros completos.
class CodigoBarrasTela extends StatefulWidget {
  const CodigoBarrasTela({super.key, required this.db, this.escolher = false});
  final Banco db;
  final bool escolher;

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
  String? _mensagem, _naoEncontrado;

  Future<void> _cadastrar(String codigo) async {
    final a = await Navigator.of(context).push<Alimento>(MaterialPageRoute(
        builder: (_) => NovoAlimentoTela(db: widget.db, codigoBarras: codigo)));
    if (a == null || !mounted) return;
    if (widget.escolher) {
      Navigator.of(context).pop(a);
    } else {
      setState(() {
        _resultado = a;
        _naoEncontrado = _mensagem = null;
      });
    }
  }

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
        _naoEncontrado = a == null ? codigo : null;
        _mensagem = a == null ? 'Código $codigo não está no Open Food Facts.' : null;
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
      body: LaminaDeVidro(child: ListView(
        padding: const EdgeInsets.all(Espaco.x4),
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(Raio.campo)),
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
          const SizedBox(height: Espaco.x3),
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
              const SizedBox(width: Espaco.x2),
              FilledButton(
                onPressed: () => _consultar(_digitado.text),
                child: const Text('Buscar'),
              ),
            ],
          ),
          const SizedBox(height: Espaco.x4),
          if (_mensagem != null) Text(_mensagem!),
          if (_naoEncontrado != null)
            Padding(
              padding: const EdgeInsets.only(top: Espaco.x2),
              child: FilledButton(
                onPressed: () => _cadastrar(_naoEncontrado!),
                child: const Text('Cadastrar pelo rótulo'),
              ),
            ),
          if (_resultado != null) _CartaoProduto(a: _resultado!),
          if (_resultado != null && widget.escolher)
            Padding(
              padding: const EdgeInsets.only(top: Espaco.x3),
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(_resultado),
                child: const Text('Usar este alimento'),
              ),
            ),
          const SizedBox(height: Espaco.x6),
          if (!widget.escolher)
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
      )),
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
    return CartaoVidro(
      child: Padding(
        padding: const EdgeInsets.all(Espaco.x4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(a.nome, style: t.titleMedium),
            Text(
              '${a.marca ?? 'Sem marca'} · ${a.codigoBarras} · ${fonteDoAlimento(a)}',
              style: t.bodySmall,
            ),
            const SizedBox(height: Espaco.x2),
            Text(alimentoCompleto(a) ? 'Completo' : 'Incompleto: falta valor no rótulo',
                style: t.labelMedium),
            const SizedBox(height: Espaco.x2),
            Text('Por $unidade', style: t.labelMedium),
            for (final (rotulo, valor) in linhas)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: Espaco.x1),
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
