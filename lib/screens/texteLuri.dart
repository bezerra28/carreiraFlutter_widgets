import 'package:flutter/material.dart'; // importa material design do Flutter

// MeuWidgets: StatefulWidget = widget que pode mudar (tem estado)
class MeuWidgetsTexte extends StatefulWidget {
  const MeuWidgetsTexte({Key? key}) : super(key: key); // construtor

  @override
  _MeuWidgetsTexteState createState() => _MeuWidgetsTexteState(); // cria o estado
}

// _MeuWidgetsTexteState: onde guardamos e mudamos os dados (estado)
class _MeuWidgetsTexteState extends State<MeuWidgetsTexte> {
  int contador = 0; // variável de estado que conta taps

  @override
  Widget build(BuildContext context) {
    // build: monta a interface toda vez que o estado muda
    return Scaffold( // estrutura básica da tela
      appBar: AppBar(
        title: const Text('Meu Widget Stateful'), // texto no topo
      ),
      body: Center( // centraliza o conteúdo
        child: Column( // organiza widgets verticalmente
          mainAxisAlignment: MainAxisAlignment.center, // centra verticalmente
          children: <Widget>[
            const Text(
              'Contador:', // rótulo fixo
            ),
            Text(
              '$contador', // mostra o valor atual do contador
              style: Theme.of(context).textTheme.headlineMedium, // usa estilo do tema
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() { // informa ao Flutter que o estado mudou
            contador++; // incrementa o contador
          });
        },
        tooltip: 'Incrementar', // texto de ajuda ao passar/segurar
        child: const Icon(Icons.add), // ícone do botão
      ),
    );
  }
}