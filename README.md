# MovieGraph — Análise de Filmes com Neo4j

## Sobre o projeto

O MovieGraph é um projeto de análise de dados desenvolvido utilizando o banco de dados em grafos Neo4j e a linguagem Cypher.

O projeto utiliza o dataset MovieLens Latest Small para representar e explorar as relações entre usuários, filmes, avaliações e tags.

A partir dessa estrutura, são realizadas consultas que permitem identificar padrões de comportamento dos usuários, popularidade dos filmes, avaliações e tendências relacionadas aos gêneros cinematográficos.

O objetivo é demonstrar na prática a modelagem, importação, consulta e análise de dados utilizando um banco de dados orientado a grafos.

## Objetivos

- Modelar um banco de dados em grafos para representar usuários, filmes, avaliações e tags.
- Criar nós, relacionamentos, propriedades e restrições de unicidade utilizando Cypher.
- Importar e estruturar dados a partir de arquivos CSV públicos.
- Explorar os relacionamentos entre usuários, filmes e tags.
- Desenvolver consultas para identificar padrões de avaliações, popularidade e preferências cinematográficas.
- Aplicar funções de agregação, filtros, ordenação, `UNWIND`, `WITH` e subconsultas com `CALL`.

## Por que utilizar um banco de dados em grafos?

O MovieGraph utiliza o Neo4j por ser um banco de dados orientado a grafos, no qual os dados são representados por nós e relacionamentos.

Diferentemente de bancos de dados relacionais tradicionais, nos quais as relações entre registros geralmente são estabelecidas por meio de chaves e operações de JOIN, o Neo4j permite representar essas conexões diretamente na estrutura do grafo.

Essa abordagem é adequada para o MovieGraph porque os dados possuem diversas relações entre si:

- Um usuário pode avaliar vários filmes.
- Um filme pode receber avaliações de vários usuários.
- Um usuário pode associar tags a filmes.
- Um filme pode estar associado a diferentes tags.

Com essa estrutura, é possível percorrer relacionamentos e realizar análises sobre os dados de maneira intuitiva, explorando as conexões existentes entre usuários, filmes e tags.

## Tecnologias utilizadas

- **Neo4j Aura:** banco de dados em grafos utilizado para armazenar e consultar os dados.
- **Cypher:** linguagem de consulta utilizada para criar nós, relacionamentos, importar dados e realizar análises.
- **MovieLens Latest Small:** dataset utilizado como fonte de dados.
- **Git e GitHub:** ferramentas utilizadas para versionamento e disponibilização do projeto.
- **Visual Studio Code:** ambiente utilizado para desenvolver e organizar os scripts Cypher e a documentação.
- **Arrows.app:** ferramenta utilizada para criar a representação visual do modelo do grafo.

## Modelo do grafo

O modelo de dados do MovieGraph foi estruturado utilizando três tipos de nós e três tipos de relacionamentos.

### Nós

| Nó | Propriedades |
|---|---|
| `User` | `userId` |
| `Movie` | `movieId`, `title`, `genres` |
| `Tag` | `name` |

### Relacionamentos

| Relacionamento | Origem | Destino | Propriedades |
|---|---|---|---|
| `RATED` | `User` | `Movie` | `rating`, `timestamp` |
| `TAGGED` | `User` | `Tag` | `timestamp` |
| `HAS_TAG` | `Movie` | `Tag` | Nenhuma |

### Diagrama

![Modelo do grafo MovieGraph](docs/graph-model.png)

O diagrama apresenta a estrutura dos nós, suas propriedades e os relacionamentos utilizados para representar as conexões entre usuários, filmes e tags.

## Dataset

O projeto utiliza o dataset **MovieLens Latest Small**, disponibilizado pelo GroupLens Research.

O conjunto de dados contém informações sobre filmes, avaliações realizadas por usuários e tags associadas aos filmes.

Foram utilizados três arquivos CSV:

| Arquivo | Descrição | Principais colunas |
|---|---|---|
| `movies.csv` | Informações dos filmes | `movieId`, `title`, `genres` |
| `ratings.csv` | Avaliações realizadas pelos usuários | `userId`, `movieId`, `rating`, `timestamp` |
| `tags.csv` | Tags associadas pelos usuários aos filmes | `userId`, `movieId`, `tag`, `timestamp` |

### Fonte dos dados

- [MovieLens — GroupLens Research](https://www.kaggle.com/datasets/pipoel/movielens-small)

Os arquivos CSV utilizados estão disponíveis no diretório `data/` deste repositório.

## Estrutura do projeto

```text
moviegraph-neo4j/
├── README.md
├── docs/
│   ├── graph-model.md
│   └── graph-model.png
├── data/
│   ├── movies.csv
│   ├── ratings.csv
│   └── tags.csv
├── queries/
│   ├── 01-modeling.cypher
│   ├── 02-data-load.cypher
│   └── 03-business-consultations.cypher
└── screenshots/
    ├── 01-HIGHEST-RATED-FILMS.png
    ├── 02-FILMS-WITH-THE-BEST-AVERAGES.png
    ├── 03-MOST-ACTIVE-USERS.png
    ├── 04-RATED-MOVIE-GENRES.png
    ├── 05-MOST-RATED-GENRES.png
    ├── 06-BEST-RATED-MOVIES-BY-GENRE.png
    ├── 07-MOST-USED-TAGS-BY-USERS.png
    └── 08-MOVIES-WITH-THE-MOST-TAGS.png
```

### Organização dos diretórios

- `docs/`: documentação e representação visual do modelo do grafo.
- `data/`: arquivos CSV utilizados na importação dos dados.
- `queries/`: scripts Cypher responsáveis pela modelagem, carga e consultas de negócio.
- `screenshots/`: capturas de tela dos resultados das consultas executadas no Neo4j.

## Como executar o projeto

### Pré-requisitos

Antes de iniciar, é necessário possuir:

- Uma conta no [Neo4j Aura](https://neo4j.com/cloud/aura/).
- Acesso ao repositório do projeto no GitHub.
- Os arquivos CSV disponíveis no diretório `data/`.

### 1. Criar uma instância no Neo4j Aura

Crie uma instância de banco de dados no Neo4j Aura e acesse o ambiente utilizando as credenciais geradas durante a criação.

### 2. Executar a modelagem

Abra o arquivo `queries/01-modeling.cypher` e execute os comandos no Neo4j Aura.

Esse script cria as restrições de unicidade utilizadas para identificar os nós `Movie`, `User` e `Tag`.

### 3. Importar os dados

Abra o arquivo `queries/02-data-load.cypher` e execute os comandos de importação.

Os dados são carregados diretamente dos arquivos CSV públicos hospedados no GitHub, utilizando `LOAD CSV WITH HEADERS`.

A importação deve seguir a ordem definida no script:

1. Filmes (`Movie`).
2. Usuários (`User`).
3. Tags (`Tag`).
4. Avaliações (`RATED`).
5. Relacionamentos de tags (`TAGGED` e `HAS_TAG`).

### 4. Executar as consultas de negócio

Após concluir a importação, abra o arquivo `queries/03-business-consultations.cypher`.

Execute individualmente as consultas para explorar os relacionamentos e realizar as análises propostas pelo projeto.

### 5. Consultar o modelo do grafo

Para visualizar a estrutura dos dados, utilize o recurso de visualização do esquema disponível no Neo4j.

## Consultas de negócio

O projeto possui oito consultas desenvolvidas para explorar os dados e identificar padrões relacionados aos filmes, usuários, avaliações e tags.

| Nº | Consulta | Objetivo |
|---|---|---|
| 01 | Top 10 filmes mais avaliados | Identificar os filmes com maior quantidade de avaliações. |
| 02 | Top 10 filmes com melhores médias | Encontrar os filmes mais bem avaliados, considerando no mínimo 100 avaliações. |
| 03 | Usuários mais ativos | Identificar os usuários que realizaram mais avaliações. |
| 04 | Gêneros mais presentes no catálogo | Analisar a distribuição dos gêneros entre os filmes. |
| 05 | Gêneros com mais avaliações | Identificar os gêneros que concentram a maior quantidade de avaliações. |
| 06 | Melhores filmes por gênero | Encontrar os 10 filmes com melhores médias em cada gênero, considerando mais de 100 avaliações por filme. |
| 07 | Tags mais utilizadas pelos usuários | Identificar as tags com maior quantidade de associações realizadas pelos usuários. |
| 08 | Filmes com mais tags | Encontrar os filmes com maior quantidade de tags associadas. |

As consultas estão disponíveis no arquivo `queries/03-business-consultations.cypher`.

## Evidências visuais

As capturas de tela abaixo apresentam os resultados das consultas executadas no Neo4j Aura, demonstrando o funcionamento do modelo e as análises realizadas.

### Resultados das consultas

**01 — Highest Rated Films**

![Highest Rated Films](screenshots/01-HIGHEST-RATED-FILMS.png)

**02 — Films With the Best Averages**

![Films With the Best Averages](screenshots/02-FILMS-WITH-THE-BEST-AVERAGES.png)

**03 — Most Active Users**

![Most Active Users](screenshots/03-MOST-ACTIVE-USERS.png)

**04 — Rated Movie Genres**

![Rated Movie Genres](screenshots/04-RATED-MOVIE-GENRES.png)

**05 — Most Rated Genres**

![Most Rated Genres](screenshots/05-MOST-RATED-GENRES.png)

**06 — Best Rated Movies by Genre**

![Best Rated Movies by Genre](screenshots/06-BEST-RATED-MOVIES-BY-GENRE.png)

**07 — Most Used Tags by Users**

![Most Used Tags by Users](screenshots/07-MOST-USED-TAGS-BY-USERS.png)

**08 — Movies With the Most Tags**

![Movies With the Most Tags](screenshots/08-MOVIES-WITH-THE-MOST-TAGS.png)

## Resultados e análises

Após a importação dos dados no Neo4j Aura, o banco apresentou os seguintes resultados:

### Nós

| Tipo | Quantidade |
|---|---:|
| Movie | 9.742 |
| User | 610 |
| Tag | 1.589 |
| **Total** | **11.941** |

### Relacionamentos

| Tipo | Quantidade |
|---|---:|
| RATED | 100.836 |
| TAGGED | 2.165 |
| HAS_TAG | 3.579 |
| **Total** | **106.580** |

No total, o grafo possui **118.521 elementos**, considerando nós e relacionamentos.

As consultas de negócio permitem explorar esses dados e identificar padrões de popularidade, avaliações, atividade dos usuários e associação de tags aos filmes.

## Dificuldades encontradas

Durante o desenvolvimento do projeto, alguns desafios foram encontrados e solucionados:

### Limite de armazenamento do Neo4j Aura

A primeira tentativa de importação utilizou um conjunto de dados muito grande, ultrapassando o limite lógico de armazenamento disponível no Neo4j Aura.

**Solução:** foi escolhido o dataset MovieLens Latest Small, que possui um volume de dados adequado para a capacidade disponível e permite realizar as análises propostas.

### Importação de arquivos CSV

Foi necessário disponibilizar os arquivos CSV publicamente para que o Neo4j Aura pudesse acessá-los durante a importação.

**Solução:** os arquivos foram armazenados no repositório GitHub e acessados por meio de URLs públicas do GitHub Raw, utilizando `LOAD CSV WITH HEADERS`.

### Prevenção de dados duplicados

Durante a modelagem, foi necessário garantir que a execução dos scripts de importação não criasse nós e relacionamentos duplicados.

**Solução:** foram utilizadas restrições de unicidade (`CONSTRAINT`) e a cláusula `MERGE`, identificando os nós por suas propriedades únicas.

### Consultas e agregações com Cypher

A construção das consultas exigiu compreender recursos como `WITH`, `UNWIND`, funções de agregação e subconsultas com `CALL`.

**Solução:** as consultas foram desenvolvidas gradualmente, permitindo agrupar avaliações, separar gêneros dos filmes e obter os filmes mais bem avaliados dentro de cada gênero.

## Autor

Desenvolvido por **Juan Pablo**.

[GitHub](https://github.com/juan-pablocc)