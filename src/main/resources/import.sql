-- Categorias
INSERT INTO categoria (id, nome) VALUES (1, 'Curso');
INSERT INTO categoria (id, nome) VALUES (2, 'Oficina');

-- Participantes
INSERT INTO participante (id, nome, email) VALUES (1, 'José Silva', 'jose@gmail.com');
INSERT INTO participante (id, nome, email) VALUES (2, 'Tiago Faria', 'tiago@gmail.com');
INSERT INTO participante (id, nome, email) VALUES (3, 'Maria do Rosário', 'maria@gmail.com');
INSERT INTO participante (id, nome, email) VALUES (4, 'Teresa Silva', 'teresa@gmail.com');

-- Atividades
INSERT INTO atividade (id, nome, descricao, preco, categoria_id)
VALUES (1, 'Curso de HTML', 'Aprenda HTML de forma prática', 80.00, 1);

INSERT INTO atividade (id, nome, descricao, preco, categoria_id)
VALUES (2, 'Oficina de Github', 'Controle versões de seus projetos', 50.00, 2);

-- Blocos
INSERT INTO bloco (id, inicio, fim, atividade_id)
VALUES (1, TIMESTAMP '2017-09-25 08:00:00', TIMESTAMP '2017-09-25 11:00:00', 1);

INSERT INTO bloco (id, inicio, fim, atividade_id)
VALUES (2, TIMESTAMP '2017-09-25 14:00:00', TIMESTAMP '2017-09-25 18:00:00', 1);

INSERT INTO bloco (id, inicio, fim, atividade_id)
VALUES (3, TIMESTAMP '2017-09-26 08:00:00', TIMESTAMP '2017-09-26 11:00:00', 2);

-- Relacionamento Participantes ↔ Atividades (tabela intermediária)
INSERT INTO atividade_participante (atividade_id, participante_id) VALUES (1, 1);
INSERT INTO atividade_participante (atividade_id, participante_id) VALUES (1, 2);
INSERT INTO atividade_participante (atividade_id, participante_id) VALUES (2, 3);
INSERT INTO atividade_participante (atividade_id, participante_id) VALUES (2, 4);
