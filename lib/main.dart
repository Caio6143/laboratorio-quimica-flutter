import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Lista(),
    ),
  );
}

class Lista extends StatefulWidget {
  const Lista({super.key});

  @override
  State<Lista> createState() => _ListaState();
}

class _ListaState extends State<Lista> {
  final List dados = [];

  Future<void> abrir([int? i]) async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Cadastro(
          registro: i == null ? null : dados[i],
        ),
      ),
    );

    if (!mounted || resultado == null) return;

    setState(() {
      if (i == null) {
        dados.add(resultado);
      } else {
        dados[i] = resultado;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Laboratório de Química'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => abrir(),
        child: const Icon(Icons.add),
      ),
      body: dados.isEmpty
          ? const Center(
        child: Text('Nenhum registro cadastrado.'),
      )
          : ListView.builder(
        itemCount: dados.length,
        itemBuilder: (context, i) {
          final r = dados[i];
          return ListTile(
            title: Text(r['amostra']),
            subtitle: Text('${r['origem']} | ${r['codigo']}'),
            onTap: () => abrir(i),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                setState(() {
                  dados.removeAt(i);
                });
              },
            ),
          );
        },
      ),
    );
  }
}

class Cadastro extends StatefulWidget {
  final Map? registro;

  const Cadastro({super.key, this.registro});

  @override
  State<Cadastro> createState() => _CadastroState();
}

class _CadastroState extends State<Cadastro> {
  final amostraController = TextEditingController();
  final origemController = TextEditingController();
  final codigoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    amostraController.text = widget.registro?['amostra'] ?? '';
    origemController.text = widget.registro?['origem'] ?? '';
    codigoController.text = widget.registro?['codigo'] ?? '';
  }

  void salvar() {
    if ([amostraController, origemController, codigoController]
        .any((controller) => controller.text.trim().isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha todos os campos obrigatórios.'),
        ),
      );
      return;
    }

    Navigator.pop(context, {
      'amostra': amostraController.text.trim(),
      'origem': origemController.text.trim(),
      'codigo': codigoController.text.trim(),
    });
  }

  @override
  void dispose() {
    amostraController.dispose();
    origemController.dispose();
    codigoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.registro == null ? 'Cadastrar Amostra' : 'Editar Amostra',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: amostraController,
            decoration: const InputDecoration(labelText: 'Amostra'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: origemController,
            decoration: const InputDecoration(labelText: 'Origem'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: codigoController,
            decoration: const InputDecoration(labelText: 'Código'),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: salvar,
            child: const Text('Salvar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
        ],
      ),
    );
  }
}