#!/usr/bin/env bash
set -e

BASE="http://localhost:8080"

echo "Criando cliente..."
curl -s -X POST "$BASE/clientes" -H "Content-Type: application/json"   -d '{"nome":"SEU_NOME_SEU_RU","clienteDesde":"2026-08-16"}'
echo

echo "Criando produto..."
curl -s -X POST "$BASE/produtos" -H "Content-Type: application/json"   -d '{"nome":"Baozi Tradicional","preco":12.50,"estoque":true}'
echo

echo "Criando pedido..."
curl -s -X POST "$BASE/pedidos" -H "Content-Type: application/json"   -d '{"clienteId":1,"produtoId":1,"quantidade":3}'
echo

echo "Listando dados..."
curl -s "$BASE/clientes"; echo
curl -s "$BASE/produtos"; echo
curl -s "$BASE/pedidos"; echo
