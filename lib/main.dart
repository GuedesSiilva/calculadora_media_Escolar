import 'package:flutter/material.dart';

//a função main() e a porta de entrada do app
void main(){
  //coloca o app flutter para rodar
  runApp(const MyApp());
}
// significa q a classe está herdando as características de um StatelessWidget
class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
    home: MediaEscolarPage(),
    );
  }
}

class MediaEscolarPage extends StatefulWidget{
  const MediaEscolarPage({super.key});

  @override
  State<MediaEscolarPage> createState() => _MediaEscolarPageState();
}


class _MediaEscolarPageState extends State<MediaEscolarPage>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de Média'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text('Minha primeira tela'),
      ),
    );
  }
}
