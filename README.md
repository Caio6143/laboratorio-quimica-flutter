# Laboratório de Química — CRUD Local em Flutter

Aplicativo desenvolvido em **Flutter** para gerenciamento local de amostras de um laboratório de química, implementado como atividade avaliativa.

## Funcionalidades

- **Listagem de registros (`Lista`):** Exibe as amostras armazenadas em memória local (`List`) com o nome da amostra como título e origem/código como informações complementares, além de estado vazio informativo quando não há registros.
- **Cadastro e Edição (`Cadastro`):** Formulário único reutilizado para cadastrar novas amostras ou editar registros existentes sem duplicação.
- **Validação de campos:** Impede o salvamento quando qualquer campo (`Amostra`, `Origem` ou `Código`) está vazio ou contém apenas espaços em branco (`.trim()`), exibindo feedback visual via `SnackBar`.
- **Exclusão:** Remoção imediata de registros diretamente pela listagem principal.
- **Gerenciamento de ciclo de vida:** Descarte adequado dos `TextEditingController` no método `dispose()`.

## Estrutura do Projeto

- `lib/main.dart`: Código-fonte completo da aplicação (`Lista` e `Cadastro`).
- `pubspec.yaml`: Dependências e metadados do projeto Flutter.

## Como Executar

1. Certifique-se de ter o **Flutter SDK** instalado e configurado na máquina.
2. Clone o repositório e acesse a pasta do projeto:
    - `git clone https://github.com/Caio6143/laboratorio-quimica-flutter.git`
    - `cd laboratorio-quimica-flutter`
3. Baixe as dependências e execute a aplicação:
    - `flutter pub get`
    - `flutter run`

## Autor

- **Caio Xavier Rocha** — https://github.com/Caio6143