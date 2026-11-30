
# Modelagem do Grafo — MovieGraph

## 1. Visão geral

O MovieGraph é um projeto de banco de dados orientado a grafos, desenvolvido com Neo4j, utilizando o conjunto de dados MovieLens.

O objetivo é representar usuários, filmes, avaliações e tags por meio de nós e relacionamentos, permitindo explorar as conexões entre esses elementos e realizar consultas sobre o comportamento dos usuários e suas interações com os filmes.

## 2. Objetivo da modelagem

A modelagem tem como finalidade definir a estrutura do grafo antes da implementação no Neo4j, identificando:

- As entidades que serão representadas como nós.
- Os relacionamentos entre essas entidades.
- As propriedades que cada nó e relacionamento armazenará.
- Os identificadores utilizados para evitar duplicações.


## 3. Nós (Nodes)

O grafo será composto por três tipos de nós:

### 3.1 User

Representa os usuários que interagem com os filmes.

**Propriedades:**
- `userId`: identificador único do usuário.

### 3.2 Movie

Representa os filmes disponíveis no conjunto de dados.

**Propriedades:**
- `movieId`: identificador único do filme.
- `title`: título do filme.
- `genres`: gêneros associados ao filme.

### 3.3 Tag

Representa as etiquetas utilizadas pelos usuários para descrever os filmes.

**Propriedades:**
- `name`: nome da tag, utilizado como identificador único.

## 4. Relacionamentos (Relationships)

O grafo terá três tipos de relacionamentos:

### 4.1 RATED

Representa uma avaliação realizada por um usuário em um filme.

**Direção:** User → Movie

**Propriedades:**
- `rating`: nota atribuída pelo usuário ao filme.
- `timestamp`: momento em que a avaliação foi realizada.

### 4.2 TAGGED

Representa uma tag adicionada por um usuário.

**Direção:** User → Tag

**Propriedades:**
- `timestamp`: momento em que a tag foi adicionada.

### 4.3 HAS_TAG

Representa a associação entre um filme e uma tag.

**Direção:** Movie → Tag

**Propriedades:**
- Não possui propriedades adicionais neste modelo.

## 5. Representação visual do grafo

A imagem abaixo apresenta a estrutura do modelo de dados, demonstrando os nós, suas propriedades e os relacionamentos entre as entidades.

![Modelo do grafo MovieGraph](modelo-grafo.png)
