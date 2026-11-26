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

## Configuração do Firebase

O app Web usa o projeto Firebase `todo-app-faculdade`. No Console do Firebase:

1. Habilite o provedor **E-mail/senha** em **Authentication > Sign-in method**.
2. Crie ou confirme o banco em **Firestore Database**.
3. Publique as regras de segurança a partir da pasta `to_do`:

   ```sh
   firebase deploy --only firestore:rules
   ```

É necessário instalar e autenticar o Firebase CLI (`firebase login`). As regras em `to_do/firestore.rules` permitem que cada usuário acesse somente suas próprias tarefas.

O `google-services.json` existente em `to_do/android/app` pertence ao projeto `to-do-list-1fc4c`. Para usar `todo-app-faculdade` também no Android, cadastre nele o app Android `com.example.to_do` e substitua esse arquivo pela configuração baixada. Caso contrário, o Android usará o projeto indicado no arquivo atual.

## Executar no navegador

Requisitos: Flutter SDK compatível com `to_do/pubspec.yaml` e Google Chrome.

No PowerShell ou terminal:

```sh
cd to_do
flutter pub get
flutter run -d chrome --web-port 8080
```

## Executar no Android

Configure um emulador ou conecte um dispositivo Android. Na pasta `to_do`, execute:

```sh
flutter pub get
flutter run
```

## Testes e análise

Na pasta `to_do`:

```sh
flutter analyze
flutter test
flutter build web
```

## Organização do código

```text
to_do/
├── lib/
│   ├── models/       # Modelo de tarefa
│   ├── screens/      # Login, cadastro e tarefas
│   ├── services/     # Integrações com Authentication e Firestore
│   └── widgets/      # Componentes reutilizáveis
└── firestore.rules   # Regras de acesso por usuário
```

Dados guardados anteriormente no SQLite do navegador não são transferidos automaticamente para o Firestore.
