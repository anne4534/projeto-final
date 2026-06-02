

Tabela: tutor

| Campo    | Tipo         | Restrições         | Descrição                    |
| -------- | ------------ | ------------------ | ---------------------------- |
| id_tutor | INT          | PK, AUTO_INCREMENT | Identificador único do tutor |
| nome     | VARCHAR(100) | NOT NULL           | Nome completo do tutor       |
| cpf      | CHAR(11)     | NOT NULL, UNIQUE   | CPF do tutor                 |
| telefone | VARCHAR(20)  | NOT NULL           | Telefone para contato        |
| email    | VARCHAR(100) | UNIQUE             | E-mail do tutor              |
| endereco | VARCHAR(200) | NOT NULL           | Endereço do tutor            |


Tabela: animal

| Campo           | Tipo         | Restrições         | Descrição                     |
| --------------- | ------------ | ------------------ | ----------------------------- |
| id_animal       | INT          | PK, AUTO_INCREMENT | Identificador único do animal |
| nome            | VARCHAR(100) | NOT NULL           | Nome do animal                |
| especie         | VARCHAR(50)  | NOT NULL           | Espécie do animal             |
| raca            | VARCHAR(50)  | NOT NULL           | Raça do animal                |
| sexo            | CHAR(1)      | CHECK              | Sexo do animal (M/F)          |
| peso            | DECIMAL(5,2) | CHECK(peso > 0)    | Peso em quilogramas           |
| data_nascimento | DATE         | NOT NULL           | Data de nascimento            |
| id_tutor        | INT          | FK                 | Tutor responsável pelo animal |

Tabela: veterinario

| Campo          | Tipo         | Restrições         | Descrição                    |
| -------------- | ------------ | ------------------ | ---------------------------- |
| id_veterinario | INT          | PK, AUTO_INCREMENT | Identificador do veterinário |
| nome           | VARCHAR(100) | NOT NULL           | Nome do profissional         |
| crmv           | VARCHAR(20)  | NOT NULL, UNIQUE   | Registro profissional        |
| telefone       | VARCHAR(20)  | NOT NULL           | Telefone de contato          |
| email          | VARCHAR(100) | UNIQUE             | E-mail profissional          |
| status         | CHAR(1)      | DEFAULT 'A', CHECK | Situação do profissional     |

 Tabela: especialidade

| Campo            | Tipo         | Restrições         | Descrição                      |
| ---------------- | ------------ | ------------------ | ------------------------------ |
| id_especialidade | INT          | PK, AUTO_INCREMENT | Identificador da especialidade |
| nome             | VARCHAR(100) | UNIQUE, NOT NULL   | Nome da especialidade          |

 Tabela: veterinario_especialidade

| Campo            | Tipo | Restrições | Descrição               |
| ---------------- | ---- | ---------- | ----------------------- |
| id_veterinario   | INT  | PK, FK     | Veterinário associado   |
| id_especialidade | INT  | PK, FK     | Especialidade associada |

 Tabela: consulta

| Campo          | Tipo        | Restrições         | Descrição                 |
| -------------- | ----------- | ------------------ | ------------------------- |
| id_consulta    | INT         | PK, AUTO_INCREMENT | Identificador da consulta |
| data_consulta  | DATETIME    | NOT NULL           | Data e hora da consulta   |
| sintomas       | TEXT        | NOT NULL           | Sintomas relatados        |
| diagnostico    | TEXT        | NOT NULL           | Diagnóstico realizado     |
| status         | VARCHAR(20) | NOT NULL           | Situação da consulta      |
| id_animal      | INT         | FK                 | Animal atendido           |
| id_veterinario | INT         | FK                 | Veterinário responsável   |

 Tabela: prontuario

| Campo             | Tipo         | Restrições         | Descrição                      |
| ----------------- | ------------ | ------------------ | ------------------------------ |
| id_prontuario     | INT          | PK, AUTO_INCREMENT | Identificador do prontuário    |
| historico_clinico | TEXT         | NOT NULL           | Histórico médico do animal     |
| alergias          | VARCHAR(255) | NULL               | Alergias registradas           |
| observacoes       | TEXT         | NULL               | Observações adicionais         |
| id_animal         | INT          | FK, UNIQUE         | Animal associado ao prontuário |

 Tabela: exame

| Campo     | Tipo          | Restrições         | Descrição              |
| --------- | ------------- | ------------------ | ---------------------- |
| id_exame  | INT           | PK, AUTO_INCREMENT | Identificador do exame |
| nome      | VARCHAR(100)  | NOT NULL           | Nome do exame          |
| valor     | DECIMAL(10,2) | CHECK(valor >= 0)  | Valor do exame         |
| descricao | TEXT          | NULL               | Descrição do exame     |

 Tabela: consulta_exame

| Campo       | Tipo | Restrições | Descrição                 |
| ----------- | ---- | ---------- | ------------------------- |
| id_consulta | INT  | PK, FK     | Consulta relacionada      |
| id_exame    | INT  | PK, FK     | Exame solicitado          |
| resultado   | TEXT | NULL       | Resultado obtido no exame |

 Tabela: medicamento

| Campo          | Tipo          | Restrições          | Descrição                    |
| -------------- | ------------- | ------------------- | ---------------------------- |
| id_medicamento | INT           | PK, AUTO_INCREMENT  | Identificador do medicamento |
| nome           | VARCHAR(100)  | NOT NULL            | Nome comercial               |
| fabricante     | VARCHAR(100)  | NOT NULL            | Fabricante do medicamento    |
| estoque        | INT           | CHECK(estoque >= 0) | Quantidade disponível        |
| valor          | DECIMAL(10,2) | CHECK(valor >= 0)   | Valor unitário               |

 Tabela: prescricao

| Campo          | Tipo         | Restrições              | Descrição                   |
| -------------- | ------------ | ----------------------- | --------------------------- |
| id_prescricao  | INT          | PK, AUTO_INCREMENT      | Identificador da prescrição |
| dosagem        | VARCHAR(100) | NOT NULL                | Dosagem prescrita           |
| frequencia     | VARCHAR(50)  | NOT NULL                | Frequência de administração |
| duracao_dias   | INT          | CHECK(duracao_dias > 0) | Duração do tratamento       |
| id_consulta    | INT          | FK                      | Consulta associada          |
| id_medicamento | INT          | FK                      | Medicamento prescrito       |
