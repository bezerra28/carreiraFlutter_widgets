//importa os widgets principal do flutter
import 'package:flutter/material.dart' ;
import 'package:newprojv02/screens/ciclo_stateful_parent.dart';
import 'package:newprojv02/screens/texteLuri.dart';
//importa as telas de outros arquivos que serao usadas na navegação
import 'package:newprojv02/screens/widgets_conteudo.dart';
import 'package:newprojv02/screens/widgets_layout.dart';

//função principal que executa o aplicativo flutter
void main() {
  runApp(const MyApp());
}
// Widget principal que define a configuração do aplicativo (tema, título, etc.).
// É um StatelessWidget, pois não precisa gerenciar estado.
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
// O método build descreve a parte da interface do usuário representada por este widget.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      //configura o tema visual do aplicativo (pedi para me explicar isso melhor)
      theme: ThemeData(
        // Define um esquema de cores baseado em uma cor semente (deepPurple).
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      //define a tela inicial do aplicativo
      home: ListContents(),
    );
  }
}


// Widget StatelessWidget para a tela principal (Catálogo de Widgets).
class ListContents extends StatelessWidget{
  // Lista de seções que serão exibidas como cards na grade.
  // Cada item descreve o título, ícone, descrição e o widget de destino (tela para navegar).
  // Isso permite reaproveitar a mesma estrutura visual para diferentes seções.
  final List<CatalagoItem> secoes = [
    CatalagoItem(titulo: 'widgets de conteudo',
      icone: Icons.text_fields,
      descricao: 'exemplo de widgets basico como text, image, icon...',
      destino: WidgetsConteudo(),
        ),
    CatalagoItem(titulo: 'texteLuri',
      icone: Icons.view_agenda,
      descricao: 'exemplo / demonstração de padding, column, flexible..',
      destino: WidgetsLayout(),
    ),
    CatalagoItem(titulo: 'ciclo de vida stateful',
      icone: Icons.sync,
      descricao: 'entendendo os ciclos de vida de um stateful widget',
      destino: CicloStateful_parent(),
    ),
    CatalagoItem(titulo: 'widgets de texte',
      icone: Icons.sync,
      descricao: 'esse eu mesmo criei para saber se aprendi',
      destino: MeuWidgetsTexte(),
    ),
  ];

  // Construtor padrão (recebe a key opcionalmente)
  ListContents({super.key});

  @override
  //o metodo build desenha a interface da tela
  Widget build(BuildContext context) {
    // Scaffold fornece a estrutura básica da página: AppBar (topo) e body (conteúdo).
    return Scaffold(
      appBar: AppBar(title: Text('Catalago de Widgets')),
      // GridView.count cria uma grade fixa com 2 colunas
      body: GridView.count(
        crossAxisCount: 2,
        padding: EdgeInsets.all(16),
        crossAxisSpacing: 16,
        childAspectRatio: 0.85,
        children: secoes.map((item) =>
          // GestureDetector captura toques no card. Ao tocar, navegamos para a tela de destino.
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => item.destino),
            ),
            // Card é um container com elevação que parece um cartão físico
            child: Card(
              elevation: 4, // sombra / profundidade do card
              // Padding adiciona espaçamento interno ao conteúdo do card
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(children: [
                  // Ícone grande representando a seção
                  Icon(item.icone, size:48, color: Colors.blue,),
                  // Título da seção. maxLines e overflow evitam que o texto quebre o layout
                  Text(
                    item.titulo,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16,),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  // Descrição menor embaixo do título
                  Text(
                    item.descricao,
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ]),
              ),
            ),
          ),
        ).toList(),
      ),
    );
  }
}

      //classe onde recebe os parametros dos botoe posso reutilizar em outro
      class CatalagoItem {
        final String titulo;
        final IconData icone;
        final String descricao;
        final Widget destino;

        CatalagoItem({
          required this.titulo,
          required this.icone,
          required this.descricao,
          required this.destino,
        });
      }