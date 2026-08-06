import 'dart:math' as math;
import 'package:flutter/material.dart';

//a função main() e a porta de entrada do app
void main() {
  //coloca o app flutter para rodar
  runApp(const MyApp());
}

// significa q a classe está herdando as características de um StatelessWidget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: MediaEscolarPage(),
    );
  }
}

class MediaEscolarPage extends StatefulWidget {
  const MediaEscolarPage({super.key});

  @override
  State<MediaEscolarPage> createState() => _MediaEscolarPageState();
}

class _MediaEscolarPageState extends State<MediaEscolarPage> {
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController nota1Controller = TextEditingController();
  final TextEditingController nota2Controller = TextEditingController();
  final TextEditingController nota3Controller = TextEditingController();
  final TextEditingController nota4Controller = TextEditingController();
  final TextEditingController frequenciaController = TextEditingController();

  void calcularMedia() {
    String nome = nomeController.text.trim();
    double? nota1 = double.tryParse(nota1Controller.text.replaceAll(",", "."));
    double? nota2 = double.tryParse(nota2Controller.text.replaceAll(",", "."));
    double? nota3 = double.tryParse(nota3Controller.text.replaceAll(",", "."));
    double? nota4 = double.tryParse(nota4Controller.text.replaceAll(",", "."));
    double? frequencia = double.tryParse(frequenciaController.text.replaceAll(",", "."));

    if (nome.isEmpty || nota1 == null || nota2 == null || nota3 == null || nota4 == null || frequencia == null) {
      mostrarMensagem("Preencha todos os campos corretamente", "Erro");
      return;
    }

    if (nota1 < 0 ||
        nota1 > 10 ||
        nota2 < 0 ||
        nota2 > 10 ||
        nota3 < 0 ||
        nota3 > 10 ||
        nota4 < 0 ||
        nota4 > 10) {
      mostrarMensagem("As notas válidas são de 0 a 10", "Erro");
      return;
    }

    double mediaCalculada = (nota1 + nota2 + nota3) / 3;
    String situacaoCalculada;
    double quantoFaltouParaAprovacao = mediaCalculada < 7 ? 7 - mediaCalculada : 0;
    

    if (mediaCalculada > 7 && frequencia >= 75) {
      situacaoCalculada = "Aprovado"; 
    } else if (mediaCalculada >= 5 && frequencia >= 75) {
      situacaoCalculada = "Recuperação";
    } else {
      situacaoCalculada = "Reprovado";
    }

    

    setState(() {
      nomeAluno = nome;
      media = mediaCalculada;
      situacao = situacaoCalculada;
      maiorNota = [nota1, nota2 ,nota3,nota4].reduce(math.max);
      menorNota = [nota1, nota2 ,nota3,nota4].reduce(math.min);
      frequenciaAluno = frequencia;
      quantoFaltou = quantoFaltouParaAprovacao;
    });

  }

  void mostrarMensagem(String mensagem, String titulo) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(titulo),
          content: Text(mensagem),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("Fechar"),
            ),
          ],
        );
      },
    );
  }

  void limparCampos() {
    nota1Controller.clear();
    nota2Controller.clear();
    nota3Controller.clear();
    nota4Controller.clear();
    nomeController.clear();
    frequenciaController.clear();

    setState(() {
      nomeAluno="";
      media=0;
      situacao="";
      maiorNota=0;
      menorNota=0;
      frequenciaAluno=0;
    });
  }

  IconData escolherIcone(){
    if(situacao =="Aprovado"){
      return Icons.check_circle;
    }
    if(situacao =="Recuperação"){
      return Icons.warning;
    }
    return Icons.cancel;
  }

  String nomeAluno = '';
  String situacao = '';
  double media = 0;
  double maiorNota= 0;
  double menorNota = 0;
  double frequenciaAluno = 0;
  double quantoFaltou =0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de Média'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.school, size: 80),
            const SizedBox(height: 10),

            const Text(
              "Média Escolar",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),

            const Text(
              "Digite o nome e as três notas do aluno",
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 25),

            TextField(
              controller: nomeController,
              decoration: const InputDecoration(
                labelText: "Nome do aluno",
                hintText: "Exemplo: Pedro",
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: nota1Controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: "Nota 1",
                hintText: "Digite uma nota de 0 a 10",
                prefixIcon: Icon(Icons.numbers),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: nota2Controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: "Nota 2",
                hintText: "Digite uma nota de 0 a 10",
                prefixIcon: Icon(Icons.numbers),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: nota3Controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: "Nota 3",
                hintText: "Digite uma nota de 0 a 10",
                prefixIcon: Icon(Icons.numbers),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: nota4Controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: "Nota 4",
                hintText: "Digite uma nota de 0 a 10",
                prefixIcon: Icon(Icons.numbers),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: frequenciaController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: "Frequência do Aluno",
                hintText: "Digite um numero de 0 a 100",
                prefixIcon: Icon(Icons.percent),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton.icon(
              onPressed: calcularMedia,
              icon: const Icon(Icons.calculate),
              label: const Text("Calcular a média"),
            ),

            const SizedBox(height: 15),

            OutlinedButton.icon(
              onPressed: limparCampos,
              icon: const Icon(Icons.delete),
              label: const Text("Limpar"),
            ),

            const SizedBox(height: 25),

            if (situacao.isNotEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Icon(
                        escolherIcone(),
                        size: 60,
                      ),

                      const SizedBox(height: 15),

                      Text(
                        "Aluno: $nomeAluno",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "Média: ${media.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "Situação: $situacao",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "Maior Nota: ${maiorNota.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Menor nota: ${menorNota.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                       Text(
                        "Frequência: $frequenciaAluno%",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                       Text(
                        "Quanto faltou para aprovação: ${quantoFaltou.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
