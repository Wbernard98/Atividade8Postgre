# ☕ Projeto SQL: Controle de Vendas - Cafeteria BomGosto

Este repositório contém os scripts SQL desenvolvidos para o controle de vendas de café da Cafeteria BomGosto, utilizando um modelo de Comandas e Cardápio.

## 🎯 Objetivo

Modelar e consultar um banco de dados relacional simples (PostgreSQL) para gerenciar o processo de venda de café, desde o cadastro dos itens (Cardápio) até o registro da venda e seus itens (Comanda).

## 🛠️ Tecnologias Utilizadas

* **Sistema de Gerenciamento de Banco de Dados:** PostgreSQL
* **Linguagem:** SQL (DDL, DML, DQL)
* **Ferramenta:** pgAdmin 4 (ambiente de desenvolvimento)

## 📁 Estrutura do Repositório

| Arquivo | Conteúdo | Descrição |
| :--- | :--- | :--- |
| `01_schema_create.sql` | DDL (`CREATE TABLE`) | Criação das tabelas e definição das chaves primárias e estrangeiras. |
| `02_data_insert.sql` | DML (`INSERT INTO`) | Inserção dos dados de exemplo (Cardápio, Comandas e Itens). |
| `03_queries.sql` | DQL (`SELECT`) | Respostas em SQL para as 5 questões de negócio propostas. |

## 📊 Modelo Entidade-Relacionamento

O banco de dados é composto por três tabelas principais interligadas:

| Tabela | Função | Relacionamento |
| :--- | :--- | :--- |
| **`cardapio`** | Armazena os cafés vendidos (nome, preço). | (1:N) com `item_comanda` |
| **`comanda`** | Armazena a venda em si (código, data, cliente). | (1:N) com `item_comanda` |
| **`item_comanda`** | Liga `comanda` a `cardapio`, armazenando a `quantidade`. | (N:M) entre `comanda` e `cardapio` |

## 🚀 Como Executar as Consultas

Para replicar e testar as consultas, siga estes passos no seu ambiente PostgreSQL (pgAdmin):

1.  **Crie o Banco de Dados:** Crie um novo banco de dados (ex: `BomGosto`).
2.  **Crie as Tabelas:** Execute o script contido em [`01_schema_create.sql`](01_schema_create.sql) para estruturar o banco.
3.  **Insira os Dados:** Execute o script contido em [`02_data_insert.sql`](02_data_insert.sql) para popular as tabelas.
4.  **Execute as Consultas:** Execute os comandos `SELECT` presentes em [`03_queries.sql`](03_queries.sql) para obter os resultados e respostas dos problemas de negócio.

## ❓ Questões de Negócio (DQL)

O arquivo [`03_queries.sql`](03_queries.sql) contém a solução para as seguintes perguntas:

1.  Listagem do cardápio ordenada por nome.
2.  Detalhamento de todas as comandas (código, data, mesa, cliente) e seus itens (nome, descrição, quantidade, preço unitário e preço total).
3.  Listagem das comandas (código, data, mesa, cliente) com o **valor total** da comanda.
4.  Listagem da questão 3, mas apenas para comandas com **mais do que um tipo de café**.
5.  Total de faturamento por data.

---

**Autor:** Wellington Vargas Bernardes
