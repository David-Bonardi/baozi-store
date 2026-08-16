# TRABALHO DE DESENVOLVIMENTO WEB BACK-END
## API REST — Baozi Store

**Aluno:** SEU_NOME  
**RU:** SEU_RU  
**Disciplina:** Desenvolvimento Web Back-End

---

## 1. Descrição da situação fictícia

A Baozi Store é uma pequena loja que vende pão chinês. Para melhorar a organização do negócio, foi criado um sistema simples para controlar clientes, produtos e pedidos.

Um cliente chamado **SEU_NOME_SEU_RU** realizou seu cadastro no sistema. O produto vendido pela loja chama-se **Baozi Tradicional** e é vendido por unidade pelo valor de **R$ 12,50**.

Em determinado momento, o cliente realizou um pedido de **3 unidades** do produto. O sistema registra o cliente, o produto comprado e a quantidade solicitada, facilitando o controle da loja.

> IMPORTANTE: use exatamente esses mesmos dados nos prints do Postman, substituindo SEU_NOME_SEU_RU pelo seu nome + RU.

---

## 2. Diagrama de Caso de Uso

Inserir aqui a imagem gerada a partir do arquivo `diagrama-caso-de-uso.puml`.

Ator principal: **Usuário da API**

Casos de uso:
- Cadastrar cliente
- Listar clientes
- Consultar cliente por ID
- Atualizar cliente
- Excluir cliente
- Cadastrar produto
- Listar produtos
- Consultar produto por ID
- Atualizar produto
- Excluir produto
- Registrar pedido
- Listar pedidos
- Consultar pedido por ID
- Atualizar pedido
- Excluir pedido

---

## 3. Especificação da API

### 3.1 Entidade Cliente

| Campo | Tipo | Descrição |
|---|---|---|
| id | Long | Identificador do cliente |
| nome | String | Nome do cliente |
| clienteDesde | LocalDate | Data desde a qual é cliente |

Endpoints:
- `POST /clientes` — cadastrar cliente
- `GET /clientes` — listar clientes
- `GET /clientes/{id}` — consultar cliente por ID
- `PUT /clientes/{id}` — atualizar cliente
- `DELETE /clientes/{id}` — excluir cliente

### 3.2 Entidade Produto

| Campo | Tipo | Descrição |
|---|---|---|
| id | Long | Identificador do produto |
| nome | String | Nome do produto |
| preco | BigDecimal | Preço unitário |
| estoque | Boolean | Indica disponibilidade em estoque |

Endpoints:
- `POST /produtos` — cadastrar produto
- `GET /produtos` — listar produtos
- `GET /produtos/{id}` — consultar produto por ID
- `PUT /produtos/{id}` — atualizar produto
- `DELETE /produtos/{id}` — excluir produto

### 3.3 Entidade Pedido

| Campo | Tipo | Descrição |
|---|---|---|
| id | Long | Identificador do pedido |
| clienteId | Long | ID do cliente |
| produtoId | Long | ID do produto |
| quantidade | Integer | Quantidade comprada |

Endpoints:
- `POST /pedidos` — registrar pedido
- `GET /pedidos` — listar pedidos
- `GET /pedidos/{id}` — consultar pedido por ID
- `PUT /pedidos/{id}` — atualizar pedido
- `DELETE /pedidos/{id}` — excluir pedido

---

## 4. Prints do Postman

> Inserir prints reais. O enunciado exige capturas de tela.

### 4.1 POST Cliente
Inserir print do `POST /clientes`.

JSON:
```json
{
  "nome": "SEU_NOME_SEU_RU",
  "clienteDesde": "2026-08-16"
}
```

### 4.2 POST Produto
Inserir print do `POST /produtos`.

JSON:
```json
{
  "nome": "Baozi Tradicional",
  "preco": 12.50,
  "estoque": true
}
```

### 4.3 POST Pedido
Inserir print do `POST /pedidos`.

JSON:
```json
{
  "clienteId": 1,
  "produtoId": 1,
  "quantidade": 3
}
```

### 4.4 GET Geral
Inserir os prints das listagens gerais:
- `GET /clientes`
- `GET /produtos`
- `GET /pedidos`

### 4.5 GET por ID
Inserir prints de consulta por ID, por exemplo:
- `GET /clientes/1`
- `GET /produtos/1`
- `GET /pedidos/1`

### 4.6 DELETE
Inserir print de uma exclusão de registro de teste.

---

## 5. Repositório

Link do GitHub:

**COLE_AQUI_O_LINK_DO_REPOSITORIO**

---

## 6. Tecnologias utilizadas

O projeto foi desenvolvido com Java 17 e Spring Boot, utilizando Spring Web para a construção da API REST, Spring Data JPA para persistência de dados e banco relacional H2. A aplicação foi organizada segundo a separação de responsabilidades em `model`, `repository` e `controller`.

Os endpoints recebem e retornam dados no formato JSON.
