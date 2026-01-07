// Importa os widgets principais do Flutter.
import 'package:flutter/material.dart';
// Importa o widget de título.
import 'package:newprojv02/widgets/titulo_secao.dart';

// Widget StatelessWidget para a tela de Widgets de Layout.
class WidgetsLayout extends StatelessWidget {
  const WidgetsLayout({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold fornece a estrutura básica da página.
    return Scaffold(
      appBar:
          AppBar(title: Text('Widgets de Layout')), // Título da barra de app.
      // Usa ListView para permitir rolagem, caso o conteúdo seja longo.
      body: ListView(
        padding: EdgeInsets.all(16), // Padding externo.
        children: [
          // --- Exemplo de Padding ---
          TituloSecao(titulo: 'Padding'),
          Container(
            color:
                Colors.amberAccent, // Cor de fundo para visualizar o Container.
            child: Padding(
              padding: EdgeInsets.all(
                  20), // Adiciona 20 pixels de espaço **dentro** do Container.
              child: Text('texto com padding interno de 20 px'),
            ),
          ),
          Divider(
            color: Colors.grey,
            thickness: 2,
            indent: 20,
            endIndent: 20,
          ),

          // --- Exemplo de Align ---
          TituloSecao(titulo: 'Align'),
          Container(
            height: 80, // Altura definida para o Container.
            color: Colors.amberAccent,
            // Align posiciona o filho dentro do Container.
            child: Align(
              alignment: Alignment
                  .topLeft, // Alinha o texto no canto superior esquerdo.
              child: Text('alinhamento de texto'),
            ),
          ),
          Divider(
            color: Colors.grey,
            thickness: 2,
            indent: 20,
            endIndent: 20,
          ),

// --- Exemplo de Center ---
          TituloSecao(titulo: 'Center'),
          Container(
            height: 80,
            color: Colors.amberAccent,
            // Center é um atalho para Align(alignment: Alignment.center).
            child: Center(
              child: Text('alinhamento de texto'),
            ),
          ),
          Divider(
            color: Colors.grey,
            thickness: 2,
            indent: 20,
            endIndent: 20,
          ),

          // --- Exemplo de SizedBox ---
          TituloSecao(titulo: 'SizeBox'),
          Column(
            children: [
              Text('texto acima'),
              SizedBox(
                  height: 20), // Cria um espaço vertical fixo de 20 pixels.
              Text('Texto abaixo'),
            ],
          ),
          Divider(
            color: Colors.grey,
            thickness: 2,
            indent: 20,
            endIndent: 20,
          ),

          // --- Exemplo de Expanded e Flexible ---
          TituloSecao(titulo: 'Expan e flexible (em Column)'),
          Container(
            height: 200, // Altura fixa para demonstrar a expansão.
            color: Colors.amberAccent,
            child: Column(// Column é o pai necessário para Expanded/Flexible.
                children: [
              // Expanded: Ocupa todo o espaço restante disponível.
              Expanded(
                child: Container(
                  color: Colors.red,
                  child: Center(
                    child: Text('Expanded'),
                  ),
                ),
              ),
              // Flexible: Permite que o filho seja dimensionado, mas não o força a preencher o espaço.
              // flex: 2 significa que ele receberá 2 partes da proporção do espaço livre.
              // No entanto, como o Container tem uma altura fixa (`height: 50`), ele só ocupará essa altura.
              Flexible(
                flex: 2,
                child: Container(
                  height: 50, // Altura fixa do Container.
                  color: Colors.green,
                  child: Center(
                    child: Text('Flexible (flex: 2)'),
                  ),
                ),
              ),
            ]
            ),
          ),
          Divider(
            color: Colors.grey,
            thickness: 2,
            indent: 20,
            endIndent: 20,
          ),
          ElevatedButton(
              //correção uva navigator.pop para voltar a tela anterior
              onPressed: () => Navigator.pop(context),
                
              child: Text('volta ao catalago principal'),
             )
        ],
      ),
    );
  }
}
