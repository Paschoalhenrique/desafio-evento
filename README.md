# 🎓 Desafio - Modelo de Domínio e ORM (Spring Boot + H2)

Este projeto foi desenvolvido como parte do **Formação Desenvolvedor Moderno - Módulo Back End** da DevSuperior.  
O objetivo é implementar um sistema para gerenciar informações de participantes e atividades de um evento acadêmico, utilizando **Spring Boot**, **Java** e **H2 Database**.

---

## 📌 Objetivo do Sistema

O sistema EVENTO deve permitir:
- Cadastro de **Participantes** (nome e email).
- Cadastro de **Categorias** (nome).
- Cadastro de **Atividades** (nome, descrição, preço, categoria).
- Cadastro de **Blocos de horário** (início e fim, vinculados a uma atividade).
- Relacionamento **Many-to-Many** entre Participantes e Atividades.

Exemplo de atividades: palestras, cursos, oficinas práticas, etc.

---

## 🏗️ Estrutura do Projeto

### Entidades criadas:
- **Categoria**
  - `id`, `nome`
  - Relacionamento: `@OneToMany` com Atividade
- **Participante**
  - `id`, `nome`, `email`
  - Relacionamento: `@ManyToMany` com Atividade
- **Atividade**
  - `id`, `nome`, `descricao`, `preco`
  - Relacionamento: `@ManyToOne` com Categoria
  - Relacionamento: `@OneToMany` com Bloco
  - Relacionamento: `@ManyToMany` com Participante
- **Bloco**
  - `id`, `inicio`, `fim`
  - Relacionamento: `@ManyToOne` com Atividade

---

## ⚙️ Tecnologias Utilizadas
- Java 17
- Spring Boot 3.x
- Spring Data JPA
- Banco de dados em memória **H2**
- Maven

---

## 🚀 Como Executar o Projeto

1. Clone o repositório:
   bash
   git clone https://github.com/Paschoalhenrique/desafio-evento.git
   cd desafio-evento

   Compile e execute:

bash
mvn spring-boot:run
Acesse o H2 Console:

URL: http://localhost:8080/h2-console

JDBC URL: jdbc:h2:mem:testdb

Usuário: sa

Senha: (vazio)

🌱 Seeding da Base de Dados
O seeding é feito via arquivo import.sql localizado em src/main/resources/.
Esse arquivo insere dados iniciais automaticamente ao subir a aplicação.

Conteúdo do import.sql:
sql
-- Categorias
INSERT INTO CATEGORIA (NOME) VALUES ('Curso');
INSERT INTO CATEGORIA (NOME) VALUES ('Oficina');

-- Participantes
INSERT INTO PARTICIPANTE (NOME, EMAIL) VALUES ('José Silva', 'jose@gmail.com');
INSERT INTO PARTICIPANTE (NOME, EMAIL) VALUES ('Tiago Faria', 'tiago@gmail.com');
INSERT INTO PARTICIPANTE (NOME, EMAIL) VALUES ('Maria do Rosário', 'maria@gmail.com');
INSERT INTO PARTICIPANTE (NOME, EMAIL) VALUES ('Teresa Silva', 'teresa@gmail.com');

-- Atividades
INSERT INTO ATIVIDADE (NOME, DESCRICAO, PRECO, CATEGORIA_ID) VALUES ('Curso de HTML', 'Aprenda HTML de forma prática', 80.00, 1);
INSERT INTO ATIVIDADE (NOME, DESCRICAO, PRECO, CATEGORIA_ID) VALUES ('Oficina de Github', 'Controle versões de seus projetos', 50.00, 2);

-- Blocos
INSERT INTO BLOCO (INICIO, FIM, ATIVIDADE_ID) VALUES (TIMESTAMP '2017-09-25 08:00:00', TIMESTAMP '2017-09-25 11:00:00', 1);
INSERT INTO BLOCO (INICIO, FIM, ATIVIDADE_ID) VALUES (TIMESTAMP '2017-09-25 14:00:00', TIMESTAMP '2017-09-25 18:00:00', 1);
INSERT INTO BLOCO (INICIO, FIM, ATIVIDADE_ID) VALUES (TIMESTAMP '2017-09-26 08:00:00', TIMESTAMP '2017-09-26 11:00:00', 2);

-- Relacionamento Participantes ↔ Atividades
INSERT INTO ATIVIDADE_PARTICIPANTE (ATIVIDADE_ID, PARTICIPANTE_ID) VALUES (1, 1);
INSERT INTO ATIVIDADE_PARTICIPANTE (ATIVIDADE_ID, PARTICIPANTE_ID) VALUES (1, 2);
INSERT INTO ATIVIDADE_PARTICIPANTE (ATIVIDADE_ID, PARTICIPANTE_ID) VALUES (2, 3);
INSERT INTO ATIVIDADE_PARTICIPANTE (ATIVIDADE_ID, PARTICIPANTE_ID) VALUES (2, 4);
🔎 Testes no H2 Console
Após rodar o projeto, execute:

sql
SELECT * FROM CATEGORIA;
SELECT * FROM PARTICIPANTE;
SELECT * FROM ATIVIDADE;
SELECT * FROM BLOCO;
SELECT * FROM ATIVIDADE_PARTICIPANTE;
Resultado esperado:
2 categorias (Curso, Oficina)

4 participantes

2 atividades

3 blocos

4 registros de relacionamento entre atividades e participantes

✅ Conclusão
Este projeto demonstra:

Modelagem de domínio com entidades e relacionamentos JPA.

Uso de banco em memória H2 para testes.

Seeding automático com import.sql.

Estrutura completa para rodar e validar no H2 Console.  
