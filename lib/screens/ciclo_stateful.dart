

import 'package:flutter/material.dart';

// Declaração de um StatefulWidget chamado `CicloStateful`.
// StatefulWidget é usado quando o widget precisa manter estado mutável
// que pode mudar durante a vida do widget (por exemplo, contadores, seleção, etc.).
class CicloStateful extends StatefulWidget {
  final Color cor;
  // Construtor padrão. `Key` é usado pelo framework para identificar widgets.
  const CicloStateful({super.key, required this.cor});

  // createState conecta este StatefulWidget com a classe que contém o estado.
  // Aqui retornamos uma instância de `_CicloStatefulState` que fará o trabalho.
  @override
  _CicloStatefulState createState() => _CicloStatefulState();
}

// Esta classe contém o "estado" do `CicloStateful`.
// Convenção: usar um nome privado (começa com `_`) para a classe de estado.
class _CicloStatefulState extends State<CicloStateful> {
  // initState é chamado somente uma vez, quando o State é criado e inserido
  // na árvore de widgets. Use-o para inicializações que precisam ocorrer
  // antes do primeiro build, como configurar controladores ou iniciar requests.
  @override
  void initState() {
    super.initState(); // sempre chame super.initState() primeiro
    // Código de inicialização aqui: por exemplo, iniciar um timer, carregar dados,
    // ou criar um AnimationController.
    //aqui e so um texto na tela
    print('iniSate: widgetfoi inserido na arvore de widgets');
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print('didChangeDependencies: widgets recebeu dependencia / mudança no contesto da arvore');
  }
  @override
  void didUpdatewidget(CicloStateful oldWidget) {
    super.didUpdateWidget(oldWidget);
    print('didUpdateWidget: widget foi atualizado / propriedades mudaram');
  }
  @override
  void dispose() {
    super.dispose();
    print('dispose: widget foi removido da arvore de widgets');
  }
  @override
  Widget build(BuildContext context) {
    print('build: constrói a interface do widget');
    // Aqui retornamos um Placeholder apenas como espaço reservado visual.
    // Placeholder é útil durante desenvolvimento para indicar onde um widget
    // final será colocado. Em um app real, substitua por widgets concretos.
    return Container(
      height: 200,
      width: 200,
      //tem que colocar widget.cor pq a cor esta na classe pai
      color: widget.cor, // acessa a propriedade `cor` do widget pai
      child: Center(child: Text('Cor atual', style: TextStyle(color: Colors.white))),
    );
  }
}

