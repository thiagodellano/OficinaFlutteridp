import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:cerradovivo/data/especies_data.dart';
import 'package:cerradovivo/models/avistamento.dart';
import 'package:cerradovivo/models/especie.dart';
import 'package:cerradovivo/providers/avistamento_provider.dart';

class NovoAvistamentoPage extends StatefulWidget {
  const NovoAvistamentoPage({super.key});

  @override
  State<NovoAvistamentoPage> createState() => _NovoAvistamentoPageState();
}

class _NovoAvistamentoPageState extends State<NovoAvistamentoPage> {
  final _formkey = GlobalKey<FormState>();
  final _localController = TextEditingController();
  Especie? _especie;
  int _quantidade = 1;
  DateTime? _dataAvistamento;

  Future<void> selecionarData() async {
  final DateTime? dataSelecionada = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime.now(),
    helpText: 'Selecione a data do avistamento',
    cancelText: 'Cancelar',
    confirmText: 'Confirmar',
  );

  if (dataSelecionada != null) {
    setState(() {
      _dataAvistamento = dataSelecionada;
    });
  }
}

  @override
  void dispose() {
    _localController.dispose();
    super.dispose();
  }

void salvar() {
  if (!_formkey.currentState!.validate()) return;

  if (_dataAvistamento == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Selecione a data do avistamento.'),
      ),
    );
    return;
  }

    context.read<AvistamentoProvider>().adicionar(
      Avistamento(
        especie: _especie!,
        local: _localController.text,
        quantidade: _quantidade,
        data: _dataAvistamento!,
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Avistamento registrado com sucesso!')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Novo Avistamento')),
      body: Form(
        key: _formkey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<Especie>(
              initialValue: _especie,
              decoration: const InputDecoration(
                labelText: 'Espécie',
                border: OutlineInputBorder(),
              ),
              items: especiesCerrado
                  .map((e) => DropdownMenuItem(value: e, child: Text(e.nome)))
                  .toList(),
              onChanged: (value) => setState(() => _especie = value),
              validator: (value) =>
                  value == null ? 'Selecione uma espécie' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _localController,
              decoration: const InputDecoration(
                labelText: 'Local',
                hintText: 'Ex.: Parque Nacional da Chapada dos Veadeiros',
                border: OutlineInputBorder(),
              ),

              validator: (value) => value == null || value.trim().length < 3
    ? 'Informe o local (mínimo de 3 caracteres)'
    : null,
),
const SizedBox(height: 16),

TextFormField(
  readOnly: true,
  decoration: const InputDecoration(
    labelText: 'Data do avistamento',
    hintText: 'Selecione uma data',
    border: OutlineInputBorder(),
    suffixIcon: Icon(Icons.calendar_today),
  ),
  controller: TextEditingController(
    text: _dataAvistamento == null
        ? ''
        : '${_dataAvistamento!.day.toString().padLeft(2, '0')}/'
          '${_dataAvistamento!.month.toString().padLeft(2, '0')}/'
          '${_dataAvistamento!.year}',
  ),
  onTap: selecionarData,
  validator: (_) => _dataAvistamento == null
      ? 'Selecione uma data'
      : null,
),

const SizedBox(height: 16),
Row(
              children: [
                const Text('Quantidade'),
                IconButton(
                  tooltip: 'Diminuir',
                  onPressed: _quantidade > 1
                      ? () => setState(() => _quantidade--)
                      : null,
                  icon: const Icon(Icons.remove),
                ),
                Text(
                  '$_quantidade',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                IconButton(
                  tooltip: 'Aumentar',
                  onPressed: () => setState(() => _quantidade++),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: salvar,
              icon: const Icon(Icons.save),
              label: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}