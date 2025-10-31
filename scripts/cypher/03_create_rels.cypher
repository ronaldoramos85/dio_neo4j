// -----------------------------------------------------------------
// 03_create_rels.cypher: CRIAÇÃO DE RELACIONAMENTOS (RELATIONSHIPS)
// Conecta os nós criados no script anterior.
// -----------------------------------------------------------------

// --- IN_GENRE (Relacionamento Gênero) ---
MATCH (s:Series {seriesId: 's01'}), (g:Genre {name: 'Sci-Fi'}) MERGE (s)-[:IN_GENRE]->(g);
MATCH (s:Series {seriesId: 's02'}), (g:Genre {name: 'Ação'}) MERGE (s)-[:IN_GENRE]->(g);
MATCH (s:Series {seriesId: 's03'}), (g:Genre {name: 'Sci-Fi'}) MERGE (s)-[:IN_GENRE]->(g);
MATCH (s:Series {seriesId: 's07'}), (g:Genre {name: 'Drama'}) MERGE (s)-[:IN_GENRE]->(g);
MATCH (s:Series {seriesId: 's09'}), (g:Genre {name: 'Suspense'}) MERGE (s)-[:IN_GENRE]->(g);

MATCH (f:Series {seriesId: 'f01'}), (g:Genre {name: 'Ação'}) MERGE (f)-[:IN_GENRE]->(g);
MATCH (f:Series {seriesId: 'f02'}), (g:Genre {name: 'Sci-Fi'}) MERGE (f)-[:IN_GENRE]->(g);
MATCH (f:Series {seriesId: 'f03'}), (g:Genre {name: 'Suspense'}) MERGE (f)-[:IN_GENRE]->(g);
MATCH (f:Series {seriesId: 'f04'}), (g:Genre {name: 'Drama'}) MERGE (f)-[:IN_GENRE]->(g);
MATCH (f:Series {seriesId: 'f05'}), (g:Genre {name: 'Sci-Fi'}) MERGE (f)-[:IN_GENRE]->(g);
MATCH (f:Series {seriesId: 'f06'}), (g:Genre {name: 'Ação'}) MERGE (f)-[:IN_GENRE]->(g);
MATCH (f:Series {seriesId: 'f09'}), (g:Genre {name: 'Comédia'}) MERGE (f)-[:IN_GENRE]->(g);


// --- DIRECTED (Relacionamento Diretor) ---
MATCH (d:Director {directorId: 'd01'}), (s:Series {seriesId: 's01'}) MERGE (d)-[:DIRECTED]->(s);
MATCH (d:Director {directorId: 'd02'}), (s:Series {seriesId: 's02'}) MERGE (d)-[:DIRECTED]->(s);
MATCH (d:Director {directorId: 'd03'}), (f:Series {seriesId: 'f01'}) MERGE (d)-[:DIRECTED]->(f);
MATCH (d:Director {directorId: 'd04'}), (f:Series {seriesId: 'f02'}) MERGE (d)-[:DIRECTED]->(f);
MATCH (d:Director {directorId: 'd05'}), (s:Series {seriesId: 's06'}) MERGE (d)-[:DIRECTED]->(s);
MATCH (d:Director {directorId: 'd06'}), (f:Series {seriesId: 'f05'}) MERGE (d)-[:DIRECTED]->(f);
MATCH (d:Director {directorId: 'd07'}), (f:Series {seriesId: 'f09'}) MERGE (d)-[:DIRECTED]->(f);


// --- ACTED_IN (Relacionamento Ator) ---
MATCH (a:Actor {actorId: 'a01'}), (s:Series {seriesId: 's01'}) MERGE (a)-[:ACTED_IN]->(s);
MATCH (a:Actor {actorId: 'a02'}), (s:Series {seriesId: 's01'}) MERGE (a)-[:ACTED_IN]->(s);
MATCH (a:Actor {actorId: 'a03'}), (s:Series {seriesId: 's02'}) MERGE (a)-[:ACTED_IN]->(s);
MATCH (a:Actor {actorId: 'a08'}), (f:Series {seriesId: 'f01'}) MERGE (a)-[:ACTED_IN]->(f);
MATCH (a:Actor {actorId: 'a09'}), (f:Series {seriesId: 'f02'}) MERGE (a)-[:ACTED_IN]->(f);
MATCH (a:Actor {actorId: 'a10'}), (f:Series {seriesId: 'f03'}) MERGE (a)-[:ACTED_IN]->(f);
MATCH (a:Actor {actorId: 'a01'}), (f:Series {seriesId: 'f04'}) MERGE (a)-[:ACTED_IN]->(f);
MATCH (a:Actor {actorId: 'a07'}), (f:Series {seriesId: 'f05'}) MERGE (a)-[:ACTED_IN]->(f);
MATCH (a:Actor {actorId: 'a05'}), (f:Series {seriesId: 'f06'}) MERGE (a)-[:ACTED_IN]->(f);
MATCH (a:Actor {actorId: 'a04'}), (s:Series {seriesId: 's07'}) MERGE (a)-[:ACTED_IN]->(s);
MATCH (a:Actor {actorId: 'a06'}), (f:Series {seriesId: 'f10'}) MERGE (a)-[:ACTED_IN]->(f);


// --- WATCHED (Relacionamento Usuário com Avaliação/Rating) - Rating 1 a 5 ---

// Usuário Alice (u01)
MATCH (u:User {userId: 'u01'}), (s:Series {seriesId: 's01'}) MERGE (u)-[:WATCHED {rating: 5}]->(s);
MATCH (u:User {userId: 'u01'}), (f:Series {seriesId: 'f02'}) MERGE (u)-[:WATCHED {rating: 4}]->(f);
MATCH (u:User {userId: 'u01'}), (f:Series {seriesId: 'f05'}) MERGE (u)-[:WATCHED {rating: 5}]->(f);

// Usuário Bob (u02)
MATCH (u:User {userId: 'u02'}), (s:Series {seriesId: 's01'}) MERGE (u)-[:WATCHED {rating: 4}]->(s);
MATCH (u:User {userId: 'u02'}), (f:Series {seriesId: 'f01'}) MERGE (u)-[:WATCHED {rating: 5}]->(f);
MATCH (u:User {userId: 'u02'}), (f:Series {seriesId: 'f06'}) MERGE (u)-[:WATCHED {rating: 3}]->(f);

// Usuário Charlie (u03)
MATCH (u:User {userId: 'u03'}), (s:Series {seriesId: 's02'}) MERGE (u)-[:WATCHED {rating: 5}]->(s);
MATCH (u:User {userId: 'u03'}), (f:Series {seriesId: 'f04'}) MERGE (u)-[:WATCHED {rating: 4}]->(f);

// Usuários 4 a 12 (Diversas avaliações)
MATCH (u:User {userId: 'u04'}), (s:Series {seriesId: 's03'}) MERGE (u)-[:WATCHED {rating: 3}]->(s);
MATCH (u:User {userId: 'u05'}), (f:Series {seriesId: 'f09'}) MERGE (u)-[:WATCHED {rating: 3}]->(f);
MATCH (u:User {userId: 'u06'}), (f:Series {seriesId: 'f10'}) MERGE (u)-[:WATCHED {rating: 4}]->(f);
MATCH (u:User {userId: 'u07'}), (s:Series {seriesId: 's06'}) MERGE (u)-[:WATCHED {rating: 2}]->(s);
MATCH (u:User {userId: 'u08'}), (s:Series {seriesId: 's07'}) MERGE (u)-[:WATCHED {rating: 4}]->(s);
MATCH (u:User {userId: 'u09'}), (f:Series {seriesId: 'f01'}) MERGE (u)-[:WATCHED {rating: 3}]->(f);
MATCH (u:User {userId: 'u10'}), (s:Series {seriesId: 's09'}) MERGE (u)-[:WATCHED {rating: 5}]->(s);
MATCH (u:User {userId: 'u11'}), (s:Series {seriesId: 's10'}) MERGE (u)-[:WATCHED {rating: 4}]->(s);
MATCH (u:User {userId: 'u12'}), (f:Series {seriesId: 'f01'}) MERGE (u)-[:WATCHED {rating: 5}]->(f);

// Retorno de Confirmação
RETURN 'Relacionamentos criados com sucesso!' AS status