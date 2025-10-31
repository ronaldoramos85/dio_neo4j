// -----------------------------------------------------------------
// 02_load_data.cypher: CRIAÇÃO E POPULAÇÃO DE NÓS (NODES)
// Cria todos os nós da base de dados.
// -----------------------------------------------------------------

// --- Usuários (12 Usuários) ---
MERGE (u1:User {userId: 'u01', name: 'Alice'})
MERGE (u2:User {userId: 'u02', name: 'Bob'})
MERGE (u3:User {userId: 'u03', name: 'Charlie'})
MERGE (u4:User {userId: 'u04', name: 'Diana'})
MERGE (u5:User {userId: 'u05', name: 'Eduardo'})
MERGE (u6:User {userId: 'u06', name: 'Fabiola'})
MERGE (u7:User {userId: 'u07', name: 'Gustavo'})
MERGE (u8:User {userId: 'u08', name: 'Helena'})
MERGE (u9:User {userId: 'u09', name: 'Igor'})
MERGE (u10:User {userId: 'u10', name: 'Julia'})
MERGE (u11:User {userId: 'u11', name: 'Kevin'})
MERGE (u12:User {userId: 'u12', name: 'Laura'});

// --- Gêneros (5 Gêneros) ---
MERGE (g1:Genre {name: 'Sci-Fi'})
MERGE (g2:Genre {name: 'Ação'})
MERGE (g3:Genre {name: 'Drama'})
MERGE (g4:Genre {name: 'Suspense'})
MERGE (g5:Genre {name: 'Comédia'});

// --- Atores (10 Atores) ---
MERGE (a1:Actor {actorId: 'a01', name: 'Ricardo Alencar'})
MERGE (a2:Actor {actorId: 'a02', name: 'Carla Dias'})
MERGE (a3:Actor {actorId: 'a03', name: 'João Melo'})
MERGE (a4:Actor {actorId: 'a04', name: 'Sofia Nogueira'})
GE (a5:Actor {actorId: 'a05', name: 'Pedro Costa'})
MERGE (a6:Actor {actorId: 'a06', name: 'Marina Lima'})
MERGE (a7:Actor {actorId: 'a07', name: 'Gabriel Torres'})
MERGE (a8:Actor {actorId: 'a08', name: 'Vitoria Sales'})
MERGE (a9:Actor {actorId: 'a09', name: 'Lucas Bento'})
MERGE (a10:Actor {actorId: 'a10', name: 'Beatriz Rocha'});

// --- Diretores (7 Diretores) ---
MERGE (d1:Director {directorId: 'd01', name: 'Heloísa Santos'})
MERGE (d2:Director {directorId: 'd02', name: 'Marcos Oliveira'})
MERGE (d3:Director {directorId: 'd03', name: 'Rita Ferreira'})
MERGE (d4:Director {directorId: 'd04', name: 'Paulo Mendes'})
MERGE (d5:Director {directorId: 'd05', name: 'Ana Souza'})
MERGE (d6:Director {directorId: 'd06', name: 'Daniel Alves'})
MERGE (d7:Director {directorId: 'd07', name: 'Erica Castro'});

// --- CONTEÚDO: 10 SÉRIES (type: 'Serie') ---
MERGE (s1:Series {seriesId: 's01', title: 'O Código da Máquina', releaseYear: 2022, type: 'Serie'})
MERGE (s2:Series {seriesId: 's02', title: 'A Sombra do Dragão', releaseYear: 2021, type: 'Serie'})
MERGE (s3:Series {seriesId: 's03', title: 'Planeta Invisível', releaseYear: 2023, type: 'Serie'})
MERGE (s4:Series {seriesId: 's04', title: 'A Ponte Estrelada', releaseYear: 2020, type: 'Serie'})
MERGE (s5:Series {seriesId: 's05', title: 'Crônicas do Tempo', releaseYear: 2024, type: 'Serie'})
MERGE (s6:Series {seriesId: 's06', title: 'Cidade Silenciosa', releaseYear: 2023, type: 'Serie'})
MERGE (s7:Series {seriesId: 's07', title: 'O Último Suspiro', releaseYear: 2022, type: 'Serie'})
MERGE (s8:Series {seriesId: 's08', title: 'Fronteira Digital', releaseYear: 2024, type: 'Serie'})
MERGE (s9:Series {seriesId: 's09', title: 'Segredos da Floresta', releaseYear: 2021, type: 'Serie'})
MERGE (s10:Series {seriesId: 's10', title: 'Labirinto de Espelhos', releaseYear: 2020, type: 'Serie'});

// --- CONTEÚDO: 10 FILMES (type: 'Movie') ---
MERGE (f1:Series {seriesId: 'f01', title: 'Top Gun: Maverick', releaseYear: 2022, type: 'Movie'})
MERGE (f2:Series {seriesId: 'f02', title: 'Duna: Parte 2', releaseYear: 2024, type: 'Movie'})
MERGE (f3:Series {seriesId: 'f03', title: 'O Poço', releaseYear: 2019, type: 'Movie'})
MERGE (f4:Series {seriesId: 'f04', title: 'A Sociedade da Neve', releaseYear: 2023, type: 'Movie'})
MERGE (f5:Series {seriesId: 'f05', title: 'Guardiões da Galáxia Vol. 3', releaseYear: 2023, type: 'Movie'})
MERGE (f6:Series {seriesId: 'f06', title: 'O Dublê', releaseYear: 2024, type: 'Movie'})
MERGE (f7:Series {seriesId: 'f07', title: 'Bela Vingança', releaseYear: 2020, type: 'Movie'})
MERGE (f8:Series {seriesId: 'f08', title: 'Robô Selvagem', releaseYear: 2024, type: 'Movie'})
MERGE (f9:Series {seriesId: 'f09', title: 'Como Ganhar Milhões Antes Que a Avó Morra', releaseYear: 2024, type: 'Movie'})
MERGE (f10:Series {seriesId: 'f10', title: 'Os Excluídos', releaseYear: 2023, type: 'Movie'});

// Retorno de Confirmação
RETURN 'Nós criados com sucesso: 12 Usuários, 5 Gêneros, 10 Atores, 7 Diretores, 20 Títulos (Series/Movies).' AS status