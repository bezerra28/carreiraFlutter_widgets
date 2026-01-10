import 'package:flutter/material.dart'; // importa widgets e Material Design do Flutter
import 'package:newprojv02/screens/ciclo_stateful.dart';
// Define um StatefulWidget que pode ter estado mutável
class CicloStateful_parent extends StatefulWidget {
  const CicloStateful_parent({Key? key}) : super(key: key); // construtor padrão

  @override // sobrescreve método da classe pai
  State<CicloStateful_parent> createState() => _CicloStateful_parentState(); // cria instância do State
}

// Classe que contém o estado (dados mutáveis) do widget
class _CicloStateful_parentState extends State<CicloStateful_parent> {
  Color corAtual = Colors.blue; // variável de estado para a cor atual

  void trocarCor(){ // método para trocar a cor
    setState(() { // informa ao Flutter que o estado mudou
      corAtual = corAtual == Colors.blue ? Colors.red : Colors.blue; // alterna entre azul e vermelho
    });
  }
  @override // sobrescreve método build
  Widget build(BuildContext context) { // constrói a interface
    return Scaffold(
      appBar: AppBar(title: Text("ciclo de vida - StatefulWidget (parent)  "),),
      body: Column(children: [
        Text('simulando os diferentes estagios do ciclo de vida de um Satate',   
        textAlign: TextAlign.center,
        ),
        SizedBox(height: 20,),
        CicloStateful(cor: corAtual), // widget filho que mostra a cor
        SizedBox(height: 20,),       
        ElevatedButton(
          onPressed: trocarCor,
          child: Text('Trocar Cor'),
        ),
      ],
      )
    );
  }
}