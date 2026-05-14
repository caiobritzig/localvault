# LocalVault

Aluno: Caio Luiz Britzig

## Descrição do App

O LocalVault é um aplicativo Flutter desenvolvido para demonstrar persistência local de dados utilizando SharedPreferences, Hive e flutter_secure_storage. O aplicativo permite salvar configurações do sistema, armazenar dados de perfil do usuário e proteger informações sensíveis localmente.

---

# Funcionalidades

## Tela de Configurações
- Alteração de tema claro/escuro
- Alteração de idioma
- Ativar/desativar notificações
- Persistência automática entre sessões utilizando SharedPreferences

## Perfil do Usuário
- Cadastro de perfil
- Exibição dos dados salvos
- Exclusão completa do perfil
- Persistência utilizando Hive

## Armazenamento Seguro
- Salvar token fictício
- Recuperar token salvo
- Excluir token
- Armazenamento criptografado utilizando flutter_secure_storage

## Migração de Dados
- Verificação de versão dos dados
- Migração automática de chaves antigas
- Registro da versão atual utilizando SharedPreferences

---

# Tecnologias Utilizadas

- Flutter
- Dart
- SharedPreferences
- Hive
- flutter_secure_storage

---

# Por que foi escolhido SharedPreferences?

O SharedPreferences foi utilizado para armazenar configurações simples do aplicativo, como tema, idioma e notificações, porque ele é leve, rápido e trabalha bem com dados simples em formato chave-valor. Além disso, é ideal para preferências do usuário que precisam permanecer salvas entre sessões.

---

# Por que foi escolhido Hive?

O Hive foi escolhido para armazenar os dados do perfil do usuário porque é um banco de dados local extremamente rápido, simples de utilizar e otimizado para aplicações Flutter. Ele permite salvar objetos personalizados utilizando TypeAdapter e funciona muito bem offline.

---

# Por que foi escolhido flutter_secure_storage?

O flutter_secure_storage foi utilizado para armazenar o token de autenticação fictício porque fornece armazenamento seguro e criptografado para dados sensíveis. Isso ajuda a proteger informações importantes do usuário seguindo boas práticas de segurança.

---

# Estrutura do Projeto

```txt
lib/
├── main.dart
├── models/
│   ├── user_profile.dart
│   └── user_profile.g.dart
├── services/
│   ├── settings_service.dart
│   ├── storage_service.dart
│   └── migration_service.dart
├── screens/
│   ├── home_screen.dart
│   ├── settings_screen.dart
│   └── profile_screen.dart
```

---

# Como Executar o Projeto

## 1. Instalar as dependências

```bash
flutter pub get
```

## 2. Executar o aplicativo

```bash
flutter run
```

---

# Persistência de Dados

## SharedPreferences
Utilizado para:
- Tema
- Idioma
- Notificações

## Hive
Utilizado para:
- Nome do usuário
- E-mail
- Data de cadastro
- Pontuação

## flutter_secure_storage
Utilizado para:
- Token de autenticação fictício

---

# Reflexão — LGPD

Se este aplicativo fosse publicado na Play Store, os dados armazenados seriam:
- Nome
- E-mail
- Token de autenticação
- Preferências do usuário

Para garantir que o usuário esteja ciente dessas informações, o aplicativo deveria apresentar uma política de privacidade clara explicando quais dados são coletados, armazenados e qual a finalidade de cada um.

Além disso, o aplicativo deve permitir que o usuário exclua seus dados a qualquer momento, garantindo o direito ao esquecimento conforme previsto pela LGPD.

---

# Prints do Aplicativo

## Tela Inicial

![Home](images/home.png)

---

## Tela de Configurações

![Settings](images/settings.png)

---

## Tela de Perfil

![Profile](images/profile.png)