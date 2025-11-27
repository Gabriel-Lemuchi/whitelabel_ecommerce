Esse é o projeto desenvolvido para o Processo Seletivo de desenvolvedor flutter/node, feito por Gabriel Lemuchi Braz

É uma aplicação mobile simples, onde há uma funcionalidade de login, uma página principal (home) para o usuário escolher se ele recebe os produtos listados, ou se ele faz uma busca pelo id e provedor (seja brazil-x ou europe-x). Também é possível filtrar na listagem por letra os produtos.

Para fazer o teste de captura se um usuário percente a Devnology ou a IN8, cadastrei dois usuários para teste: user@dev.com e user@in8.com, no arquivo user.service.ts, ambos com a senha "password" para testar. Tendo a funcionalidade de whitelabel, ele tem uma função de captura onde ele detecta se o email encerra com "@dev.com" ou "@in8.com" (verificar em client_detector.dart e na api_service.dart). Com isso, ele detecta o cliente e insere o tema atual em "theme_notifier.dart".

Para rodar o arquivo, segui os seguintes procedimentos:

-Fui no terminal do VSCode
-Dei o comando cd frontend\whitelabel_app para entrar no diretório do projeto
-"flutter run -d chrome" para rodar o frontend
-Abri um novo terminal e dei o comando cd backend\nest-api para entrar no diretório do projeto
-"npm run start:dev" para rodar o backend
