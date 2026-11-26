# To-Do List

Aplicativo Flutter para organizar tarefas. Usuários podem criar uma conta, entrar e gerenciar suas tarefas, que são salvas na nuvem com Firebase Authentication e Cloud Firestore.

## Funcionalidades

- Cadastro, login e logout com e-mail e senha.
- Proteção da tela de tarefas para usuários autenticados.
- CRUD completo: criar, listar, editar, concluir e excluir tarefas.
- Tarefas isoladas por usuário.
- Validação de formulários e mensagens para erros comuns.

## Tecnologias

- Flutter e Dart.
- Firebase Authentication.
- Cloud Firestore.
- Navegação entre as telas de login, cadastro e tarefas.

## Configuração do Firebase

O projeto Web está configurado para o projeto Firebase `todo-app-faculdade`. No Console do Firebase:

1. Em **Authentication > Sign-in method**, habilite **E-mail/senha**.
2. Crie ou confirme o banco em **Firestore Database**.
3. Publique as regras de segurança a partir da pasta `to_do`:

   ```sh
   firebase deploy --only firestore:rules
   ```

   O Firebase CLI deve estar instalado e autenticado (`firebase login`). As regras estão em `firestore.rules` e limitam cada usuário às próprias tarefas.

O `google-services.json` Android que já existe no repositório aponta para outro projeto Firebase (`to-do-list-1fc4c`). Para que Android use o mesmo projeto Web, adicione o app Android com o identificador `com.example.to_do` no projeto `todo-app-faculdade` e substitua `android/app/google-services.json` pelo arquivo baixado desse projeto. Sem essa troca, a versão Android usará a configuração presente no arquivo.

## Executar no navegador

Requisitos: Flutter SDK compatível com `environment.sdk` em `pubspec.yaml` e Google Chrome.

Na pasta `to_do`:

```sh
flutter pub get
flutter run -d chrome --web-port 8080
```

Também é possível validar o projeto com:

```sh
flutter analyze
flutter test
flutter build web
```

## Executar no Android

Configure um emulador ou conecte um dispositivo Android. Depois, na pasta `to_do`:

```sh
flutter pub get
flutter run
```

## Estrutura

```text
lib/
├── models/       # Modelo de tarefa
├── screens/      # Login, cadastro e tarefas
├── services/     # Integrações com Authentication e Firestore
└── widgets/      # Componentes reutilizáveis
firestore.rules   # Regras de acesso por usuário
```

## Dados locais anteriores

Dados que foram salvos anteriormente no SQLite do navegador permanecem no IndexedDB local e não são transferidos automaticamente para o Firestore. As tarefas criadas após esta alteração serão salvas na nuvem.
