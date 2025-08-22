
Equipe: Mateus Miranda, Ruan Gouveia, Lauro Gabriel, Arthur Henrique

--POVOAMENTO DO BANCO DE DADOS 

--FOI USADO PARA LIPAR O DB E REINICIAR O CONTADOR DE ID
TRUNCATE TABLE
  assinatura, avaliacao, conteudo, episodio, filme, genero,
    historico, lista_desejo, lista_desejo_conteudo, plano, serie,
    temporada, usuario, conteudo_genero, historico_assinatura
RESTART IDENTITY CASCADE;



-- PASSO: INSERÇÃO DOS DADOS DE EXEMPLO


-- Inserindo Dados Básicos (com apenas 1 administrador)
INSERT INTO administrador (nome, email, senha) VALUES
('Lauro', 'lauro@admin.com', 'hash_senha_segura_1');


INSERT INTO usuario (nome, email, senha) VALUES
('Mateus', 'mateus@email.com', 'hash_senha_segura'),
('Ruan', 'ruan@email.com', 'hash_senha_segura'),
('Arthur', 'arthur@email.com', 'hash_senha_segura'),
('Denilson', 'denilson@email.com', 'hash_senha_segura'),
('chapola', 'chapola@email.com', 'hash_senha_segura'),
('Helena Andrade', 'helena@email.com', 'hash_senha_segura'),
('Igor Martins', 'igor@email.com', 'hash_senha_segura'),
('Juliana Paes', 'juliana@email.com', 'hash_senha_segura'),
('Lucas Barbosa', 'lucas@email.com', 'hash_senha_segura'),
('Mariana Ferreira', 'mariana@email.com', 'hash_senha_segura'),
('Nelson Rodrigues', 'nelson@email.com', 'hash_senha_segura'),
('Olivia Dias', 'olivia@email.com', 'hash_senha_segura'),
('Paulo Vieira', 'paulo@email.com', 'hash_senha_segura'),
('Quintino Barros', 'quintino@email.com', 'hash_senha_segura'),
('Renata Vasconcellos', 'renata@email.com', 'hash_senha_segura'),
('Sergio Reis', 'sergio@email.com', 'hash_senha_segura'),
('Tatiana Almeida', 'tatiana@email.com', 'hash_senha_segura'),
('Ulisses Guimarães', 'ulisses@email.com', 'hash_senha_segura'),
('Vanessa Camargo', 'vanessa@email.com', 'hash_senha_segura'),
('Wagner Moura', 'wagner@email.com', 'hash_senha_segura');


INSERT INTO genero (nome) VALUES
('Ação'), ('Comédia'), ('Drama'), ('Ficção Científica'), ('Suspense'), ('Aventura'), ('Fantasia'), ('Terror');

INSERT INTO plano (tipo, valor) VALUES
('Basico', 29.90), ('Padrao', 39.90), ('Premium', 59.90);

-- Assinaturas dos Usuários
INSERT INTO assinatura (id_usuario, id_plano, status, data_inicio) VALUES
(1, 2, 'Ativo', '2025-06-01'),
(1, 1, 'Cancelado', (CURRENT_DATE - INTERVAL '15 days')), -- Mateus, Cancelado (passado recente)
(2, 3, 'Ativo', '2025-05-20'),
(3, 1, 'Ativo', '2025-07-10'),
(4, 2, 'Cancelado', (CURRENT_DATE - INTERVAL '1 month')), -- Denilson, Cancelado (passado recente)
(5, 3, 'Ativo', '2025-08-01'),
(6, 1, 'Ativo', '2025-08-11'),
(7, 2, 'Ativo', '2025-07-25'),
(8, 3, 'Ativo', '2025-06-15'),
(9, 1, 'Cancelado', (CURRENT_DATE - INTERVAL '3 weeks')), -- Lucas, Cancelado (passado recente)
(10, 2, 'Ativo', '2025-08-18'),
(11, 3, 'Ativo', '2025-07-30'),
(12, 1, 'Ativo', '2025-08-05'),
(13, 2, 'Ativo', '2025-08-12'),
-- Quintino (14) não tem assinatura
(15, 3, 'Ativo', '2025-06-22'),
(16, 1, 'Ativo', '2025-07-18'),
(17, 2, 'Cancelado', (CURRENT_DATE - INTERVAL '2 months')),-- Tatiana, Cancelado (passado recente)
-- Ulisses (18) não tem assinatura
(19, 3, 'Ativo', '2025-08-19'),
(20, 1, 'Ativo', '2025-08-20');



-- Catálogo de Conteúdo (Todos os conteúdos associados ao administrador de ID = 1)
INSERT INTO conteudo (titulo, descricao, tipo, ano_lancamento, id_administrador) VALUES
('O Agente Infiltrado', 'Um espião veterano é forçado a sair da aposentadoria para uma última missão que pode mudar o mundo.', 'Filme', 2023, 1),
('A Herança Perdida', 'Após a morte de seu avô, irmãos encontram um mapa que os leva em uma aventura hilária e perigosa.', 'Filme', 2021, 1),
('Crônicas de Marte', 'No planeta vermelho, astronautas descobrem uma forma de vida que desafia tudo o que sabem sobre o universo.', 'Filme', 2024, 1),
('A Conspiração Silenciosa', 'Um jornalista investigativo se aproxima demais da verdade sobre uma operação secreta e precisa lutar por sua vida.', 'Filme', 2018, 1),
('Retalhos de uma Vida', 'Um drama emocionante sobre as memórias de um artesão.', 'Filme', 2017, 1),
('Riso Contagiante', 'Dois amigos se metem em apuros durante uma viagem de carro.', 'Filme', 2019, 1),
('O Reino das Sombras', 'Em uma terra mágica dividida pela guerra, uma antiga profecia sobre um herdeiro perdido começa a se realizar.', 'Serie', 2022, 1),
('Código Zero', 'Um grupo de hackers idealistas luta contra uma corporação de tecnologia que monitora a vida de todos.', 'Serie', 2023, 1),
('Herdeiros do Dragão', 'Dois reinos à beira da guerra dependem de uma antiga e perigosa magia de dragões para sobreviver.', 'Serie', 2024, 1),
('Vila das Flores', 'As vidas entrelaçadas dos moradores de uma pequena e charmosa cidade do interior, cheia de segredos.', 'Serie', 2022, 1);

-- Ligando Conteúdos e Gêneros
INSERT INTO conteudo_genero (id_conteudo, id_genero) VALUES
(1, 1), (1, 5), (2, 6), (2, 2), (3, 4), (3, 5), (4, 5), (4, 3), (5, 3), (6, 2), (7, 7), (7, 6), (8, 5), (8, 4), (9, 7), (9, 1), (10, 3), (10, 2);

-- Detalhes de Filmes e Séries
INSERT INTO filme (id_filme, duracao, url) VALUES
(1, '02:10:00', 'https://badplay.com/filme/1'),(2, '01:55:00', 'https://badplay.com/filme/2'),(3, '02:45:00', 'https://badplay.com/filme/3'),
(4, '02:05:00', 'https://badplay.com/filme/4'),(5, '01:40:00', 'https://badplay.com/filme/5'),(6, '01:35:00', 'https://badplay.com/filme/6');
INSERT INTO serie (id_serie) VALUES (7), (8), (9), (10);

-- Temporadas e Episódios
INSERT INTO temporada (id_serie, numero_temporada) VALUES (7, 1), (7, 2), (8, 1), (9, 1), (10, 1), (10, 2);
INSERT INTO episodio (id_temporada, numero_episodio, duracao, url) VALUES
(1, 1, '00:52:00', 'https://badplay.com/serie/7/t1/e1'), (1, 2, '00:48:30', 'https://badplay.com/serie/7/t1/e2'), -- O Reino das Sombras T1
(2, 1, '00:51:00', 'https://badplay.com/serie/7/t2/e1'), (2, 2, '00:53:10', 'https://badplay.com/serie/7/t2/e2'), -- O Reino das Sombras T2
(3, 1, '00:45:00', 'https://badplay.com/serie/8/t1/e1'), (3, 2, '00:46:20', 'https://badplay.com/serie/8/t1/e2'), -- Código Zero T1
(4, 1, '01:02:00', 'https://badplay.com/serie/9/t1/e1'), (4, 2, '00:59:10', 'https://badplay.com/serie/9/t1/e2'), -- Herdeiros do Dragão T1
(5, 1, '00:42:00', 'https://badplay.com/serie/10/t1/e1'), (5, 2, '00:41:30', 'https://badplay.com/serie/10/t1/e2'), -- Vila das Flores T1
(6, 1, '00:43:00', 'https://badplay.com/serie/10/t2/e1'), (6, 2, '00:45:00', 'https://badplay.com/serie/10/t2/e2'); -- Vila das Flores T2


--Recomendção

INSERT INTO recomendacao (id_usuario, id_conteudo, motivo) VALUES
(1, 3, 'Melhor filme de ficção científica que já vi! Imperdível.'),
(2, 7, 'Para quem gosta de fantasia, esta série é obrigatória.'),
(8, 3, 'A trama é genial, vale cada minuto.'),
(11, 10, 'Uma série leve e divertida para relaxar.'),
(20, 1, 'Muita ação e suspense do início ao fim. Recomendo!');




-- Interações dos Usuários
-- Usuários com muitas avaliações: 1, 2, 8, 11, 20
-- Usuários com poucas avaliações: 5, 13
-- Usuários sem avaliações: 3, 4, 6, 7, 9, 10, 12, 14, 15, 16, 17, 18, 19
INSERT INTO avaliacao (id_usuario, id_conteudo, nota) VALUES
(1, 1, 4.5), (1, 3, 5.0), (1, 7, 4.8), (2, 1, 4.0), (2, 7, 4.9), (8, 8, 4.2), (8, 3, 4.9), (11, 2, 3.5), (11, 10, 4.4), (20, 1, 5.0), (20, 7, 5.0),
(5, 4, 3.0), (13, 9, 4.0);

-- Histórico de visualização bem distribuído
INSERT INTO historico (id_usuario, id_conteudo) VALUES
(1, 1), (1, 2), (1, 3), (2, 1), (2, 7), (3, 8), (4, 10), (5, 1), (5, 2), (6, 3), (7, 4), (8, 5), (8, 6), (8, 7), (9, 8), (10, 9),
(11, 10), (12, 1), (13, 2), (14, 3), (15, 7), (16, 8), (17, 1), (19, 7), (20, 1), (20, 3), (20, 7), (20, 9);

-- Usuários com lista de desejo: 1, 4, 15, 19
-- Usuários sem lista de desejo: todos os outros
INSERT INTO lista_desejo (id_usuario, nome) VALUES
(1, 'Filmes para o Fim de Semana'), (4, 'Séries que preciso começar'), (15, 'Clássicos para ver'), (19, 'Recomendações');
INSERT INTO lista_desejo_conteudo (id_lista, id_conteudo) VALUES
(1, 2), (1, 4), (2, 7), (2, 9), (3, 5), (3, 6), (4, 8), (4, 10);

INSERT INTO historico_assinatura (id_assinatura, acao, data_registro, detalhe) VALUES
--...
(2, 'Cancelado', (CURRENT_TIMESTAMP - INTERVAL '14 days'), 'Usuário solicitou cancelamento.'),
(5, 'Cancelado', (CURRENT_TIMESTAMP - INTERVAL '25 days'), 'Fim do período de teste.');




