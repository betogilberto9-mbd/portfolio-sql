# Projeto 1 — Auditoria de qualidade de dados: base de vendas

**Base:** 30 clientes, 12 produtos e 90 pedidos, de 02/10/2026 a 27/12/2026.

## O problema
Antes de usar os números de vendas para decidir, é preciso saber se a base é confiável. Este projeto revisa os cadastros e os pedidos e separa o que precisa de correção do que já pode ser usado.

## O que foi encontrado

| Conferência | Resultado |
|---|---|
| Clientes sem telefone | **5 de 30** |
| Pedidos com valor zerado/divergente | **2 de 90** (esperado R$ 299,00 e R$ 129,90) |
| E-mails duplicados | 0 |
| Datas inválidas | 0 |
| Pedidos sem cliente (órfãos) | 0 |

## Conclusão (linguagem de cliente)
Revisei a base de vendas de outubro a dezembro de 2026 (30 clientes e 90 pedidos) e encontrei dois pontos para corrigir antes de usar os números para decidir: 5 clientes estão sem telefone para contato e 2 pedidos estão com valor zerado, o que distorce o total de vendas até ser corrigido. Os demais cadastros estão consistentes — sem e-mails duplicados, sem datas inválidas e sem pedidos órfãos — então, fora esses 7 registros, a base já serve para relatórios de vendas por período, cidade e categoria.

## Entrega
Página de auditoria em [`auditoria.html`](auditoria.html). Consultas em [`consultas.sql`](consultas.sql).
