import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Carrossel de Formulários',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Carrossel de Micro-Formulários')),
        body: const HorizontalFormList(),
      ),
    );
  }
}

class HorizontalFormList extends StatefulWidget {
  const HorizontalFormList({super.key});

  @override
  State<HorizontalFormList> createState() => _HorizontalFormListState();
}

class _HorizontalFormListState extends State<HorizontalFormList> {
  final List<FormData> forms = List.generate(5, (_) => FormData());

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(8),
      itemCount: forms.length,
      itemBuilder: (context, index) {
        return SizedBox(
          width: 300,
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 4,
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: FormCard(
                formData: forms[index],
                onChanged: (data) {
                  setState(() {
                    forms[index] = data;
                  });
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

class FormData {
  String nome = '';
  DateTime? dataNascimento;
  String sexo = '';
}

class FormCard extends StatefulWidget {
  final FormData formData;
  final ValueChanged<FormData> onChanged;

  const FormCard({super.key, required this.formData, required this.onChanged});

  @override
  State<FormCard> createState() => _FormCardState();
}

class _FormCardState extends State<FormCard> {
  late TextEditingController nomeController;

  @override
  void initState() {
    super.initState();
    nomeController = TextEditingController(text: widget.formData.nome);
  }

  @override
  void dispose() {
    nomeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Campo Nome
        TextField(
          controller: nomeController,
          decoration: const InputDecoration(
            labelText: 'Nome Completo',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            widget.formData.nome = value;
            widget.onChanged(widget.formData);
          },
        ),
        const SizedBox(height: 10),

        // Campo Data de Nascimento
        InkWell(
          onTap: () async {
            final date = await showDatePicker(
              context: context,
              initialDate: widget.formData.dataNascimento ?? DateTime(2000),
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
            );
            if (date != null) {
              setState(() {
                widget.formData.dataNascimento = date;
                widget.onChanged(widget.formData);
              });
            }
          },
          child: InputDecorator(
            decoration: const InputDecoration(
              labelText: 'Data de Nascimento',
              border: OutlineInputBorder(),
            ),
            child: Text(
              widget.formData.dataNascimento != null
                  ? "${widget.formData.dataNascimento!.day.toString().padLeft(2, '0')}/"
                        "${widget.formData.dataNascimento!.month.toString().padLeft(2, '0')}/"
                        "${widget.formData.dataNascimento!.year}"
                  : 'Selecione',
            ),
          ),
        ),
        const SizedBox(height: 10),

        // Campo Sexo
        DropdownButtonFormField<String>(
          value: widget.formData.sexo.isEmpty ? null : widget.formData.sexo,
          decoration: const InputDecoration(
            labelText: 'Sexo',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(value: 'Homem', child: Text('Homem')),
            DropdownMenuItem(value: 'Mulher', child: Text('Mulher')),
          ],
          onChanged: (value) {
            widget.formData.sexo = value ?? '';
            widget.onChanged(widget.formData);
          },
        ),
      ],
    );
  }
}
