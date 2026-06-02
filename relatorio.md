# Explicação Textual do Projeto

## Domínio do Projeto

O projeto consiste no desenvolvimento de um banco de dados para uma clínica veterinária denominada VetCare, com o objetivo de armazenar e gerenciar informações relacionadas aos tutores, animais, veterinários, consultas, exames, medicamentos, prescrições e prontuários.

O sistema foi projetado para apoiar as atividades rotineiras de uma clínica veterinária moderna, permitindo o registro do histórico clínico dos pacientes, acompanhamento dos atendimentos realizados, controle de medicamentos e gerenciamento das especialidades dos profissionais responsáveis pelos atendimentos. Foram considerados diferentes tipos de animais, incluindo espécies domésticas e exóticas, como cães, gatos, cavalos, iguanas, peixes, aves e pequenos mamíferos, tornando o banco de dados mais próximo de um cenário real.

## Regras de Negócio

1. Um tutor pode possuir vários animais, porém cada animal possui apenas um tutor responsável.

2. Cada animal possui um único prontuário clínico, utilizado para armazenar seu histórico médico, alergias e observações relevantes.

3. Um animal pode realizar diversas consultas ao longo da vida, permitindo o acompanhamento contínuo de sua saúde.

4. Cada consulta é realizada por apenas um veterinário, porém um veterinário pode atender diversas consultas.

5. Um veterinário pode possuir uma ou mais especialidades, e uma especialidade pode ser compartilhada por vários veterinários.

6. Durante uma consulta podem ser solicitados diversos exames, e um mesmo exame pode ser utilizado em diferentes consultas.

7. Uma consulta pode gerar nenhuma, uma ou várias prescrições médicas.

8. Cada prescrição está associada a um único medicamento cadastrado no sistema.

## Decisões de Modelagem

A entidade Tutor foi separada da entidade Animal para evitar redundância de informações. Dessa forma, quando um tutor possui mais de um animal, seus dados pessoais são armazenados apenas uma vez.

A entidade Prontuario foi modelada separadamente para representar o histórico clínico permanente do animal, estabelecendo um relacionamento do tipo 1:1.

As entidades Veterinario e Especialidadeforam relacionadas por meio da tabela associativa Veterinario_Especialidade, permitindo representar corretamente o relacionamento muitos-para-muitos existente entre profissionais e áreas de atuação.

As entidades Consulta e Exame foram relacionadas através da tabela associativa Consulta_Exame, pois uma consulta pode solicitar vários exames e um exame pode ser utilizado em diversas consultas.

A entidade Prescricao foi criada para registrar os medicamentos receitados em cada consulta, possibilitando que uma consulta possua múltiplos medicamentos prescritos.

## Normalização

O banco de dados foi estruturado seguindo os princípios da Terceira Forma Normal (3FN).

A modelagem adotada elimina redundâncias e dependências indevidas entre atributos, garantindo que cada informação seja armazenada apenas uma vez e que todas as tabelas representem entidades específicas do domínio.

