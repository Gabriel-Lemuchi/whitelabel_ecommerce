Auth:

-POST /auth/login:

Autentica o usuário de acordo com o client detectado.

Headers obrigatórios
Header Valor
x-client-host dev.com ou in8.com

Body:
{
"email": "user@dev.com",
"password": "password"
}

Resposta:

{
"access_token": "jwt-token",
"user": {
"id": "u-1",
"email": "user@dev.com",
"clientId": "c-devnology"
}
}

Clients:

-GET /clients:

Retorna todos os clientes configurados no backend.

GET /clients/me:

Retorna o client detectado pelo middleware via x-client-host.

Exemplo de resposta:

{
"id": "c-in8",
"name": "IN8"
}

Products

GET /products:

Retorna todos os produtos unificados (Brasil + Europa) em um único array.

IDs retornados no formato:

    brazil-1
    europe-3

GET /products/id/:id

Busca por ProviderId, sem saber se o produto é Brasil ou Europa.

Exemplo:

    /products/id/3

GET /products/:globalId

Busca pelo ID global:

    /products/brazil-3
    /products/europe-1

GET /products/:provider/:id

Busca por provider explícito.

Exemplos:

    /products/brazil/2
    /products/europe/10
