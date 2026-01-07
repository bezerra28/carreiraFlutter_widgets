import 'package:flutter/material.dart';
import 'package:newprojv02/main.dart';

import '../widgets/titulo_secao.dart';

// Widget de tela que mostra exemplos básicos de widgets de conteúdo
// Comentários neste arquivo explicam trechos para um iniciante entender
class WidgetsConteudo extends StatelessWidget {
  const WidgetsConteudo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Scaffold fornece a estrutura visual básica (appBar, body, floatingActionButton...)
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widgets de conteúdo'), // título mostrado na barra superior
      ),
      // ListView permite rolagem vertical quando o conteúdo ultrapassa a altura da tela
      body: ListView(
        padding: const EdgeInsets.all(16), // espaçamento interno ao redor dos itens
        children: [
          // TituloSecao é um widget customizado (veja `../widgets/titulo_secao.dart`)
          // usado para separar visualmente seções do conteúdo
          TituloSecao(
            titulo: 'Textos',
          ),

          // Exemplo de widget Text com estilo explícito
          const Text(
            'Texto estilizado',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          // Outro Text com estilo mais simples
          const Text(
            'Texto com estilo padrão',
            style: TextStyle(
              fontSize: 18,
            ),
          ),

          // Divider desenha uma linha divisória para separar seções
          const Divider(
            color: Colors.grey,
            thickness: 2,
            indent: 20,
            endIndent: 20,
          ),

          TituloSecao(
            titulo: 'Imagem',
          ),

          // Image.network carrega uma imagem da internet (pode demorar)
          // Em um app real, considere tratamento de erro e placeholder
          Image.network(
            'https://picsum.photos/id/237/200/300',
            height: 240,
          ),

          const Divider(
            color: Colors.grey,
            thickness: 2,
            indent: 20,
            endIndent: 20,
          ),

          TituloSecao(
            titulo: 'Icone',
          ),

          // Row organiza widgets na horizontal; aqui usamos ícones como exemplo
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Icon(
                Icons.favorite,
                color: Colors.red,
                size: 32,
              ),
              Icon(
                Icons.star,
                color: Colors.amber,
                size: 32,
              ),
              Icon(
                Icons.settings,
                color: Colors.blue,
                size: 32,
              ),
            ],
          ),

          const Divider(
            color: Colors.grey,
            thickness: 2,
            indent: 20,
            endIndent: 20,
          ),

          TituloSecao(
            titulo: 'Elevated button',
          ),

          // ElevatedButton executa uma ação quando pressionado.
          // Aqui o código usa Navigator.pushAndRemoveUntil para navegar para
          // `ListContents()` e limpar o histórico de rotas (remove todas as rotas anteriores).
          // Para simplesmente voltar à tela anterior, prefira `Navigator.pop(context)`.
          ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => ListContents()),
                (Route<dynamic> route) => false,
              );
            },
            child: const Text('Clique aqui para voltar '),
          ),
        ],
      ),
    );
  }
}
 
