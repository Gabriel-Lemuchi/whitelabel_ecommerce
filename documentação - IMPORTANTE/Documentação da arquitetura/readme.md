Este é o aplicativo Flutter desenvolvido para o processo seletivo de Flutter/NodeJS da IN8.
A aplicação possui login, listagem de produtos, filtros, busca por ID, além da funcionalidade de Whitelabel.

Whitelabel (Devnology / IN8):

-O app identifica o cliente automaticamente através do domínio do email:

    user@dev.com: Tema Devnology (verde)
    user@in8.com: Tema IN8 (roxo)
    Outros: Tema padrão (azul)

-A detecção é feita por:

    client_detector.dart → identifica o cliente pelo email
    api_service.dart → informa o cliente para backend
    theme_notifier.dart → aplica o tema correto

Login

O login é simples: email + senha.
Para testes, foram criados no backend:

    user@dev.com (senha: password)
    user@in8.com (senha: password)

Funcionalidades Principais

1. Listagem de produtos:

   Busca os produtos a partir da API própria (não diretamente do fornecedor) e mostra nome, preço, imagem e detalhes

2. Filtro por letra:

   Campo na listagem que filtra produtos pela letra inicial do nome

3. Busca por ID e provedor:

   Exibe produto específico consultado pelo usuário
   Provedores: brazil-x e europe-x
