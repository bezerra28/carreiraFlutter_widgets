 # Instruções Copilot / Agente de IA para newprojv02

 Este arquivo fornece informações práticas e objetivas para tornar um agente de IA produtivo neste projeto Flutter.

 **Visão Geral**
 - **Tipo:** Aplicativo Flutter único (multi-plataforma) gerado com `flutter create`.
 - **Código principal:** `lib/` (entrada principal em `lib/main.dart`).
 - **Runners nativos:** `android/`, `ios/`, `windows/`, `macos/`, `linux/` — cada pasta contém bootstrap nativo e registradores de plugins gerados.

 **Arquivos-chave**
 - `lib/main.dart` — app Material simples; bom ponto de partida para alterações de UI.
 - `pubspec.yaml` — metadados do projeto e versões (SDK: `>=2.17.1 <3.0.0`).
 - `analysis_options.yaml` — regras de lint (usa `flutter_lints`).
 - `test/widget_test.dart` — exemplo de teste para executar com `flutter test`.

 **Fluxos de compilação e execução (exemplos)**
 - Instalar/atualizar dependências: `flutter pub get`
 - Rodar no dispositivo padrão: `flutter run`
 - Rodar no Android: `flutter run -d <device-id>` (ex.: `flutter run -d emulator-5554`)
 - Rodar no Windows desktop: `flutter run -d windows`
 - Executar testes: `flutter test`
 - Logs detalhados para depuração: `flutter run --verbose`

 Observação: a árvore contém pastas `build/` com artefatos gerados — evite editar arquivos gerados (ex.: registradores gerados de plugins).

 **Padrões & convenções do projeto**
 - Null-safety habilitada (seguir tipos não-nulos quando possível).
 - Dependências mínimas; se adicionar pacotes, atualize `pubspec.yaml` e execute `flutter pub get`.
 - Estrutura padrão Flutter: `main()` -> `runApp()` -> `MaterialApp` em `lib/`.
 - Alterações específicas de plataforma devem ficar nas pastas nativas (`android/`, `ios/`, etc.).

 **Pontos de integração e comunicação entre componentes**
 - Arquivos de registro de plugins são gerados nos runners de plataforma (e.g., `android/`, `ios/`). Ao adicionar plugins nativos, o Flutter registra automaticamente nesses locais.
 - Recursos de rede podem ser usados diretamente em widgets (veja `Image.network(...)` em `lib/main.dart`).

 **Testes & Linting**
 - Executar `flutter test` para rodar os testes existentes (`test/widget_test.dart`).
 - Lints via `analysis_options.yaml`; siga as regras ao adicionar/alterar código.

 **Tarefas comuns**
 - Adicionar dependência: editar `pubspec.yaml` → `flutter pub get` → `flutter analyze` → `flutter test`.
 - Hot reload durante execução: pressione `r` no terminal do `flutter run`.

 **Arquivos que você provavelmente irá editar**
 - `lib/` (código do app), `test/` (testes), `pubspec.yaml` (dependências), `analysis_options.yaml` (lints).

 **O que não alterar**
 - Não commitar alterações em `build/`, `ios/Flutter/ephemeral/`, `android/.gradle/` ou outros diretórios gerados.

 **Exemplos do repositório**
 - `lib/main.dart` contém `MaterialApp`, `Scaffold`, `AppBar`, `Column`, `Image.network(...)` — use esse estilo para mudanças pequenas de UI.
 - `pubspec.yaml` demonstra dependências mínimas e restrição de SDK; mantenha novas versões compatíveis com esse intervalo.

 Se precisar de mais detalhes (CI, imagens de emulador, convenções de branches, templates de PR), peça e eu adiciono.
