// -----------------------------------------------------------------
// 01_constraints.cypher: CRIAÇÃO DE CONSTRAINTS DE UNICIDADE E ÍNDICES
// Garante a integridade e unicidade dos IDs dos nós.
// -----------------------------------------------------------------

// --- Limpeza (Opcional: para reexecução) ---
DROP CONSTRAINT user_id_unique IF EXISTS;
DROP CONSTRAINT series_id_unique IF EXISTS;
DROP CONSTRAINT genre_name_unique IF EXISTS;
DROP CONSTRAINT actor_id_unique IF EXISTS;
DROP CONSTRAINT director_id_unique IF EXISTS;

// --- Criação de Constraints UNIQUE (Melhora a performance em MATCH) ---
CREATE CONSTRAINT user_id_unique IF NOT EXISTS FOR (u:User) REQUIRE u.userId IS UNIQUE;
CREATE CONSTRAINT series_id_unique IF NOT EXISTS FOR (s:Series) REQUIRE s.seriesId IS UNIQUE;
CREATE CONSTRAINT genre_name_unique IF NOT EXISTS FOR (g:Genre) REQUIRE g.name IS UNIQUE;
CREATE CONSTRAINT actor_id_unique IF NOT EXISTS FOR (a:Actor) REQUIRE a.actorId IS UNIQUE;
CREATE CONSTRAINT director_id_unique IF NOT EXISTS FOR (d:Director) REQUIRE d.directorId IS UNIQUE;

// Retorno de Confirmação
RETURN 'Constraints criadas com sucesso!' AS status