import 'package:flutter/material.dart';

// Widget simples que exibe um título de seção com estilo consistente
// Ideal para reutilizar quando você quer um título grande e em negrito
class TituloSecao extends StatelessWidget {
  // Texto do título passado pelo construtor
  final String titulo;

  // Construtor recebe `titulo` como obrigatório. `super.key` permite
  // que o widget seja identificado corretamente pela árvore de widgets.
  const TituloSecao({super.key, required this.titulo,});

  @override
  Widget build(BuildContext context) {
    // Retornamos um Text estilizado. O `Text` é o widget básico para mostrar
    // string na tela. Aqui definimos tamanho, peso e cor do texto.
    return Text(
      titulo,
      style: TextStyle(
        fontSize: 24, // tamanho da fonte
        fontWeight: FontWeight.bold, // negrito
        // Color.fromARGB(a, r, g, b): define cor usando componentes alfa e RGB
        color: const Color.fromARGB(233, 122, 7, 93),
      ),
    );
  }
}





