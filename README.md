# 🎬 dio_neo4j: Grafo de Recomendação de Streaming

Este repositório contém o script Cypher para a criação de um modelo de dados em grafo no Neo4j, simulando uma base de dados de uma plataforma de streaming. O objetivo principal é demonstrar as capacidades do Neo4j na modelagem de relacionamentos complexos entre **Usuários**, **Séries/Filmes**, **Atores**, **Diretores** e **Gêneros** para fins de recomendação de conteúdo.

## ⚙️ Estrutura do Grafo (Schema)

O esquema do grafo é composto por cinco tipos de nós e cinco tipos principais de relacionamentos.

### Tipos de Nós (Labels)

| Label | Propriedades Chave | Descrição |
| :--- | :--- | :--- |
| `User` | `userId`, `name` | Representa os usuários da plataforma. |
| `Series` | `seriesId`, `title`, `releaseYear`, `type` | Representa as séries e filmes (`type: 'Serie'` ou `'Movie'`). |
| `Actor` | `actorId`, `name` | Representa os atores e atrizes. |
| `Director` | `directorId`, `name` | Representa os diretores. |
| `Genre` | `name` | Representa os gêneros de conteúdo (e.g., 'Sci-Fi', 'Ação'). |

### Tipos de Relacionamentos

| Tipo | De (Start Node) | Para (End Node) | Propriedades Chave |
| :--- | :--- | :--- | :--- |
| `:WATCHED` | `User` | `Series` | `rating` (Avaliação de 1 a 5). |
| `:ACTED_IN` | `Actor` | `Series` | (Nenhuma) |
| `:DIRECTED`| `Director` | `Series` | (Nenhuma) |
| `:IN_GENRE`| `Series` | `Genre` | (Nenhuma) |

## 🚀 Como Iniciar

### Pré-requisitos

1.  Uma instância do **Neo4j** (local ou, preferencialmente, o [Neo4j AuraDB Free](https://neo4j.com/cloud/platform/auradb/)).
2.  Acesso ao **Neo4j Browser** para rodar os scripts Cypher.

### 1. Clonar o Repositório

```bash
git clone [https://github.com/seu-usuario/dio_neo4j.git](https://github.com/seu-usuario/dio_neo4j.git)
cd dio_neo4j/cypher