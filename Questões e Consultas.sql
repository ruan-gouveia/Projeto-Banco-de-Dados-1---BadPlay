
Equipe: Mateus Miranda, Ruan Gouveia, Lauro Gabriel, Arthur Henrique

--QUESTÕES E CONSULTAS SQL

-- 1.Total de usuários ativos ( com assinatura válidas) no último mês?
-- 2.Mostrar a lista de desejo criada por um usuário específico.
-- 3.Listar os filmes de um determinado gênero.
-- 4.Qual a série com maior número de temporadas disponíveis .
-- 5.Listar todos os episódios da primeira temporada de uma série específica.
-- 6.Quantos filmes lançados após 2020 estão catalogados por gêneros.
-- 7.Filmes de ação com nota maior que 8 lançados após 2020.
-- 8.Mostrar descrição de um filme ou série específica.
-- 9.Comparar número de filmes e séries na plataforma.
-- 10.Encontrar usuários que nunca criaram listas de desejo.
-- 11.Mostrar os 5 filmes ou séries mais bem avaliados.
-- 12.Contar quantos administradores existem no sistema. 
-- 13.Quais usuários cancelaram suas assinaturas nos últimos 3 meses .
-- 14.Listar filmes com menor audiência.
-- 15.Quais tipos de conteúdos cada administrador gerencia. 




-- BLOCO FINAL COM AS 15 CONSULTAS
-- Compatível com a estrutura DDL e o povoamento final.


-- 1. Total de usuários ativos (com assinaturas válidas) no último mês
-- Nota: Para os dados de exemplo (datas em 2025), esta consulta pode não retornar resultados.
-- Ela funcionaria corretamente com dados reais. A consulta seguinte mostra todos os ativos.
SELECT COUNT(DISTINCT id_usuario) AS total_usuarios_ativos_ultimo_mes
FROM assinatura
WHERE status = 'Ativo' AND data_fim >= (CURRENT_DATE - INTERVAL '1 month');

-- Consulta alternativa para ver todos os usuários com assinaturas ativas no futuro:
SELECT COUNT(DISTINCT id_usuario) AS total_usuarios_ativos
FROM assinatura
WHERE status = 'Ativo' AND data_fim >= CURRENT_DATE;


-- 2. Mostrar a lista de desejo criada por um usuário específico (ID=1)
SELECT
    u.nome AS nome_do_usuario,
    ld.nome AS nome_da_lista,
    c.titulo AS item_na_lista
FROM
    lista_desejo ld
JOIN
    usuario u ON ld.id_usuario = u.id_usuario
JOIN
    lista_desejo_conteudo ldc ON ld.id_lista = ldc.id_lista
JOIN
    conteudo c ON ldc.id_conteudo = c.id_conteudo
WHERE
    u.id_usuario = 1;


-- 3. Listar os filmes de um determinado gênero (Ex: Ficção Científica)
SELECT
    c.titulo,
    c.ano_lancamento
FROM
    conteudo c
JOIN
    conteudo_genero cg ON c.id_conteudo = cg.id_conteudo
JOIN
    genero g ON cg.id_genero = g.id_genero
WHERE
    g.nome = 'Ficção Científica' AND c.tipo = 'Filme';


-- 4. Qual a série com maior número de temporadas disponíveis
SELECT
    c.titulo,
    COUNT(t.id_temporada) AS numero_de_temporadas
FROM
    conteudo c
JOIN
    serie s ON c.id_conteudo = s.id_serie
JOIN
    temporada t ON s.id_serie = t.id_serie
GROUP BY
    c.titulo
ORDER BY
    numero_de_temporadas DESC
LIMIT 1;


-- 5. Listar todos os episódios da primeira temporada de uma série específica (Ex: O Reino das Sombras, EX: ep1 e ep2)
SELECT
    c.titulo AS nome_da_serie,
    t.numero_temporada,
    e.numero_episodio  AS numero_do_episodio,
    e.duracao
FROM
    episodio e
JOIN
    temporada t ON e.id_temporada = t.id_temporada
JOIN
    serie s ON t.id_serie = s.id_serie
JOIN
    conteudo c ON s.id_serie = c.id_conteudo
WHERE
    c.titulo = 'O Reino das Sombras' AND t.numero_temporada = 1;


-- 6. Quantos filmes lançados após 2020 estão catalogados por gênero
SELECT
    g.nome AS genero,
    COUNT(c.id_conteudo) AS quantidade_de_filmes
FROM
    conteudo c
JOIN
    conteudo_genero cg ON c.id_conteudo = cg.id_conteudo
JOIN
    genero g ON cg.id_genero = g.id_genero
WHERE
    c.ano_lancamento > 2020 AND c.tipo = 'Filme'
GROUP BY
    g.nome
ORDER BY
    quantidade_de_filmes DESC;


-- 7. Filmes de ação com nota média maior que 4.0, lançados após 2020
-- (Nota: A pergunta original pedia nota > 8, ajustamos para > 4.0 para se adequar à escala de 0-5)
SELECT
    c.titulo,
    c.ano_lancamento,
    AVG(a.nota) AS media_de_avaliacoes
FROM
    conteudo c
JOIN
    conteudo_genero cg ON c.id_conteudo = cg.id_conteudo
JOIN
    genero g ON cg.id_genero = g.id_genero
JOIN
    avaliacao a ON c.id_conteudo = a.id_conteudo
WHERE
    c.tipo = 'Filme'
    AND c.ano_lancamento > 2020
    AND g.nome = 'Ação'
GROUP BY
    c.id_conteudo, c.titulo, c.ano_lancamento
HAVING
    AVG(a.nota) > 4.0;


-- 8. Mostrar descrição de um filme ou série específica (Ex: Crônicas de Marte)
SELECT
    titulo,
    descricao
FROM
    conteudo
WHERE
    titulo = 'Crônicas de Marte';


-- 9. Comparar número de filmes e séries na plataforma
SELECT
    tipo,
    COUNT(*) AS quantidade
FROM
    conteudo
GROUP BY
    tipo;


-- 10. Encontrar usuários que nunca criaram listas de desejo
SELECT u.nome
FROM usuario u
LEFT JOIN lista_desejo ld ON u.id_usuario = ld.id_usuario
WHERE ld.id_lista IS NULL;



-- 11. Mostrar os 5 filmes ou séries mais bem avaliados
SELECT
    c.titulo,
    c.tipo,
    AVG(a.nota) AS nota_media,
    COUNT(a.id_avaliacao) AS total_avaliacoes
FROM
    avaliacao a
JOIN
    conteudo c ON a.id_conteudo = c.id_conteudo
GROUP BY
    c.id_conteudo, c.titulo, c.tipo
ORDER BY
    nota_media DESC, total_avaliacoes DESC
LIMIT 5;


-- 12. Contar quantos administradores existem no sistema
SELECT COUNT(*) AS total_de_administradores FROM administrador;


-- 13. Quais usuários cancelaram suas assinaturas nos últimos 3 meses
SELECT DISTINCT
    u.nome
FROM
    usuario u
JOIN
    assinatura a ON u.id_usuario = a.id_usuario
WHERE
    a.status = 'Cancelado'
    AND a.data_inicio >= (CURRENT_DATE - INTERVAL '3 months');


-- 14. Listar filmes com menor audiência (menor número de visualizações)
SELECT
    c.titulo,
    COUNT(h.id_historico) AS numero_de_visualizacoes
FROM
    conteudo c
LEFT JOIN
    historico h ON c.id_conteudo = h.id_conteudo
WHERE
    c.tipo = 'Filme'
GROUP BY
    c.id_conteudo, c.titulo
ORDER BY
    numero_de_visualizacoes ASC
LIMIT 5;


-- 15. Quais tipos de conteúdos cada administrador gerencia
SELECT
    adm.nome AS nome_do_administrador,
    c.tipo AS tipo_de_conteudo,
    COUNT(c.id_conteudo) AS quantidade_gerenciada
FROM
    administrador adm
JOIN
    conteudo c ON adm.id_administrador = c.id_administrador
GROUP BY
    adm.nome, c.tipo
ORDER BY
    adm.nome, c.tipo;
