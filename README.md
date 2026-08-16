# Baozi Store — API REST

Projeto preparado para a atividade prática de Desenvolvimento Web Back-End.

## Tecnologias

- Java 17
- Spring Boot 3.2.0
- Spring Web
- Spring Data JPA
- H2
- Maven

## Estrutura mínima

- `model`
- `repository`
- `controller`

## Como executar

### IntelliJ / Eclipse
1. Abra a pasta do projeto como projeto Maven.
2. Aguarde o Maven baixar as dependências.
3. Execute `BaoziStoreApplication.java`.

### Terminal
```bash
mvn spring-boot:run
```

A API ficará disponível em:

```text
http://localhost:8080
```

## Endpoints

### Clientes
- `POST /clientes`
- `GET /clientes`
- `GET /clientes/{id}`
- `PUT /clientes/{id}` (extra/opcional)
- `DELETE /clientes/{id}`

### Produtos
- `POST /produtos`
- `GET /produtos`
- `GET /produtos/{id}`
- `PUT /produtos/{id}` (extra/opcional)
- `DELETE /produtos/{id}`

### Pedidos
- `POST /pedidos`
- `GET /pedidos`
- `GET /pedidos/{id}`
- `PUT /pedidos/{id}` (extra/opcional)
- `DELETE /pedidos/{id}`

## JSONs para os prints

> Troque `SEU_NOME_SEU_RU` pelo seu nome seguido do RU, como pede o enunciado.

### Criar cliente
```json
{
  "nome": "SEU_NOME_SEU_RU",
  "clienteDesde": "2026-08-16"
}
```

### Criar produto
```json
{
  "nome": "Baozi Tradicional",
  "preco": 12.50,
  "estoque": true
}
```

### Criar pedido
> Crie primeiro Cliente e Produto. Se ambos receberem id `1`, use:

```json
{
  "clienteId": 1,
  "produtoId": 1,
  "quantidade": 3
}
```

## Ordem recomendada dos prints do Postman

1. POST `/clientes`
2. POST `/produtos`
3. POST `/pedidos`
4. GET `/clientes`
5. GET `/produtos`
6. GET `/pedidos`
7. GET `/clientes/1`
8. GET `/produtos/1`
9. GET `/pedidos/1`
10. DELETE de uma entidade de teste

A coleção pronta para importar no Postman está na pasta `postman/`.

## Banco H2

O H2 foi escolhido porque o enunciado permite banco relacional MySQL, MariaDB ou H2 e ele reduz a configuração necessária.

Console:
```text
http://localhost:8080/h2-console
```

Configuração:
```text
JDBC URL: jdbc:h2:file:./data/baozistore
User: sa
Password: (vazio)
```

## Entrega

Na pasta `docs/` há:
- texto-base do relatório;
- diagrama de caso de uso em PlantUML;
- checklist de entrega.

Antes de entregar:
- substitua `SEU_NOME_SEU_RU`;
- faça os prints reais no Postman;
- coloque o link real do seu GitHub;
- exporte o relatório final em PDF.
