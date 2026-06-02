# VetCare 

## Descrição do Projeto

O projeto VetCare consiste no desenvolvimento de um banco de dados relacional para gerenciamento de uma clínica veterinária.O sistema foi modelado utilizando os conceitos de modelagem conceitual, lógica e física, permitindo o armazenamento e gerenciamento de informações relacionadas a:

* Tutores
* Animais
* Veterinários
* Especialidades
* Consultas
* Prontuários
* Exames
* Medicamentos
* Prescrições

O banco de dados foi desenvolvido utilizando MySQL/MariaDB, seguindo os princípios da Terceira Forma Normal (3FN) e aplicando restrições de integridade para garantir a consistência dos dados.


## Objetivos

* Aplicar conceitos de modelagem de banco de dados.
* Implementar relacionamentos 1:1, 1:N e N:N.
* Utilizar chaves primárias e estrangeiras.
* Aplicar regras de integridade e normalização.
* Desenvolver consultas SQL simples e avançadas.
* Simular um ambiente real de clínica veterinária.


## Tecnologias Utilizadas

* MySQL / MariaDB
* XAMPP
* MySQL Workbench
* GitHub
* Markdown

## Estrutura do projeto
VetCare/
│
├── README.md
├── vetcare.sql
├── consultas.sql
├── relatorio.md
├── dicionario_dados.md
├── DER.png
Arquivos:
README.md
Documento principal do projeto contendo descrição, objetivos, integrantes e instruções de execução.

sql/vetcare.sql
Script completo contendo:
CREATE DATABASE
CREATE TABLE
ALTER TABLE
INSERT INTO
Permite recriar completamente o banco de dados.

sql/consultas.sql
Arquivo contendo as consultas SQL desenvolvidas para o projeto, acompanhadas de comentários explicativos.

docs/relatorio.md
Relatório técnico principal do projeto.

docs/dicionario_dados.md
Documentação de todas as tabelas, atributos, tipos de dados, restrições e descrições.

imagens/DER.png
Diagrama Entidade-Relacionamento (DER) do banco de dados.

## Modelo Entidade-Relacionamento (DER)

O banco de dados possui as seguintes entidades principais:

* Tutor
* Animal
* Veterinário
* Especialidade
* Consulta
* Exame
* Medicamento
* Prontuário
* Prescrição

Além das tabelas associativas:

* Veterinario_Especialidade
* Consulta_Exame

### Relacionamentos

* Tutor → Animal (1:N)
* Animal → Consulta (1:N)
* Animal → Prontuário (1:1)
* Veterinário → Consulta (1:N)
* Veterinário ↔ Especialidade (N:N)
* Consulta ↔ Exame (N:N)
* Consulta → Prescrição (1:N)
* Medicamento → Prescrição (1:N)



## Como Executar o Projeto

### 1. Criar o banco de dados

Importe o arquivo:

```sql
vetcare.sql
```

utilizando o phpMyAdmin ou MySQL Workbench.

### 2. Executar as consultas

As consultas utilizadas no projeto estão disponíveis no arquivo:

```sql
consultas.sql
```

### 3. Verificar a documentação

A documentação complementar encontra-se na pasta:

```text
docs/
```


## Integrantes

* Anne Karoline Pacheco Ribeiro

## Disciplina

Banco de Dados

Engenharia da Computação


## Licença

Projeto desenvolvido exclusivamente para fins acadêmicos.
