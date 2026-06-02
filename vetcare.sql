-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 02/06/2026 às 18:13
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `vetcare`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `animal`
--

CREATE TABLE `animal` (
  `id_animal` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `especie` varchar(50) NOT NULL,
  `raca` varchar(50) NOT NULL,
  `sexo` char(1) NOT NULL,
  `peso` decimal(5,2) NOT NULL,
  `data_nascimento` date NOT NULL,
  `id_tutor` int(11) NOT NULL
) ;

--
-- Despejando dados para a tabela `animal`
--

INSERT INTO `animal` (`id_animal`, `nome`, `especie`, `raca`, `sexo`, `peso`, `data_nascimento`, `id_tutor`) VALUES
(1, 'Ayla', 'Cachorro', 'Basenji', 'F', 10.50, '2022-01-15', 1),
(2, 'Koda', 'Cachorro', 'Akita Inu', 'M', 34.00, '2020-09-11', 2),
(3, 'Mochi', 'Cachorro', 'Shiba Inu', 'M', 11.20, '2021-06-03', 3),
(4, 'Gaia', 'Cachorro', 'Whippet', 'F', 12.80, '2022-07-28', 4),
(5, 'Ozzy', 'Cachorro', 'Basset Hound', 'M', 24.30, '2019-11-12', 5),
(6, 'Nala', 'Gato', 'Ragdoll', 'F', 5.60, '2021-03-14', 6),
(7, 'Tom', 'Gato', 'Sphynx', 'M', 4.10, '2022-10-02', 7),
(8, 'Olivia', 'Gato', 'British Shorthair', 'F', 5.30, '2020-12-18', 8),
(9, 'Bolt', 'Cachorro', 'Cane Corso', 'M', 46.50, '2019-05-20', 9),
(10, 'Amora', 'Cachorro', 'Samoieda', 'F', 23.10, '2021-08-17', 10),
(11, 'Trov?o', 'Cavalo', 'Mangalarga Marchador', 'M', 420.00, '2017-04-10', 11),
(12, 'Safira', 'Cavalo', 'Quarto de Milha', 'F', 450.00, '2018-09-15', 12),
(13, 'Apollo', 'Cavalo', 'Crioulo', 'M', 410.00, '2019-02-22', 13),
(14, 'Spike', 'Iguana', 'Iguana Verde', 'M', 4.50, '2021-07-12', 14),
(15, 'Jade', 'Iguana', 'Iguana Azul', 'F', 3.80, '2022-05-30', 15),
(16, 'Nemo', 'Peixe', 'Peixe-palha?o', 'M', 0.20, '2024-01-10', 1),
(17, 'Dory', 'Peixe', 'Cirurgi?o-Azul', 'F', 0.25, '2024-02-18', 2),
(18, 'Pingo', 'Coelho', 'Lionhead', 'M', 2.40, '2023-06-15', 3),
(19, 'Loro', 'Papagaio', 'Papagaio-Verdadeiro', 'M', 0.90, '2020-08-08', 4),
(20, 'Kiwi', 'Calopsita', 'Arlequim', 'F', 0.11, '2023-11-25', 5),
(21, 'Nebulosa', 'Gato', 'Noruegu?s da Floresta', 'F', 6.20, '2021-05-12', 6),
(22, 'Fenrir', 'Cachorro', 'Malamute do Alasca', 'M', 38.50, '2020-08-20', 7),
(23, 'Ziggy', 'Fur?o', 'Dom?stico', 'M', 1.30, '2023-03-11', 8),
(24, 'Pandora', 'Cobra', 'Corn Snake', 'F', 1.10, '2022-10-01', 9),
(25, 'Atlas', 'Tartaruga', 'Tigre-d\'?gua', 'M', 2.80, '2018-06-14', 10),
(26, 'Muffin', 'Porquinho-da-?ndia', 'Abiss?nio', 'F', 0.90, '2024-01-25', 11),
(27, 'Sirius', 'Cachorro', 'Borzoi', 'M', 34.00, '2019-11-08', 12),
(28, 'Aurora', 'Gato', 'Azul Russo', 'F', 4.70, '2022-04-30', 13),
(29, 'Mushu', 'Lagarto', 'Drag?o Barbudo', 'M', 0.65, '2023-07-19', 14),
(30, 'Coral', 'Peixe', 'Betta', 'F', 0.08, '2024-02-10', 15),
(31, 'P?gaso', 'Cavalo', 'Puro Sangue Ingl?s', 'M', 470.00, '2017-09-02', 1),
(32, 'Loki', 'Cachorro', 'Xoloitzcuintle', 'M', 18.40, '2021-01-18', 2),
(33, 'Jujuba', 'Coelho', 'Hotot', 'F', 2.20, '2023-08-05', 3),
(34, 'Esmeralda', 'Arara', 'Arara Canind?', 'F', 1.10, '2020-12-12', 4),
(35, 'Kraken', 'Polvo', 'Polvo-comum', 'M', 3.50, '2024-03-01', 5);

-- --------------------------------------------------------

--
-- Estrutura para tabela `consulta`
--

CREATE TABLE `consulta` (
  `id_consulta` int(11) NOT NULL,
  `data_consulta` datetime NOT NULL DEFAULT current_timestamp(),
  `sintomas` text NOT NULL,
  `diagnostico` text DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Agendada',
  `id_animal` int(11) NOT NULL,
  `id_veterinario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `consulta`
--

INSERT INTO `consulta` (`id_consulta`, `data_consulta`, `sintomas`, `diagnostico`, `status`, `id_animal`, `id_veterinario`) VALUES
(31, '2026-01-10 09:00:00', 'Febre e apatia', 'Infec??o bacteriana', 'Conclu?da', 1, 1),
(32, '2026-01-12 10:30:00', 'Claudica??o leve', 'Distens?o muscular', 'Conclu?da', 2, 4),
(33, '2026-01-15 14:00:00', 'Perda de apetite', 'Gastrite', 'Conclu?da', 3, 1),
(34, '2026-01-18 11:00:00', 'Coceira intensa', 'Dermatite al?rgica', 'Conclu?da', 4, 2),
(35, '2026-01-20 16:00:00', 'Dor lombar', 'H?rnia de disco inicial', 'Conclu?da', 5, 5),
(36, '2026-01-22 08:30:00', 'Sopro card?aco', 'Cardiomiopatia Hipertr?fica', 'Conclu?da', 6, 3),
(37, '2026-01-24 13:00:00', 'Perda de pelos', 'Dermatofitose', 'Conclu?da', 7, 2),
(38, '2026-01-26 15:00:00', 'Secre??o ocular', 'Conjuntivite', 'Conclu?da', 8, 6),
(39, '2026-01-28 10:00:00', 'Dor articular', 'Displasia coxofemoral', 'Conclu?da', 9, 4),
(40, '2026-01-30 17:00:00', 'Ganho excessivo de peso', 'Obesidade Canina', 'Conclu?da', 10, 15),
(41, '2026-02-02 09:00:00', 'Fadiga e queda de desempenho', 'S?ndrome de Cushing Equina', 'Conclu?da', 11, 12),
(42, '2026-02-04 14:30:00', 'Claudica??o', 'Artrite', 'Conclu?da', 12, 4),
(43, '2026-02-06 08:30:00', 'Perda de rendimento', 'Anemia', 'Conclu?da', 13, 3),
(44, '2026-02-08 11:00:00', 'Mand?bula amolecida', 'Doen?a Metab?lica ?ssea', 'Conclu?da', 14, 11),
(45, '2026-02-10 15:00:00', 'Fraqueza muscular', 'Hipocalcemia', 'Conclu?da', 15, 11),
(46, '2026-02-12 09:00:00', 'Manchas douradas na pele', 'Doen?a do Veludo', 'Conclu?da', 16, 11),
(47, '2026-02-13 10:00:00', 'Nado irregular', 'Infec??o parasit?ria', 'Conclu?da', 17, 11),
(48, '2026-02-15 14:00:00', 'Perda de equil?brio', 'Encefalitozoonose', 'Conclu?da', 18, 10),
(49, '2026-02-17 16:00:00', 'Dificuldade respirat?ria', 'Aspergilose', 'Conclu?da', 19, 10),
(50, '2026-02-19 09:00:00', 'Secre??o nasal', 'Psitacose', 'Conclu?da', 20, 10),
(51, '2026-02-21 11:00:00', 'Hipertrofia card?aca', 'Cardiomiopatia Hipertr?fica', 'Conclu?da', 21, 3),
(52, '2026-02-23 13:00:00', 'Dor articular', 'Displasia de quadril', 'Conclu?da', 22, 4),
(53, '2026-02-25 10:00:00', 'Letargia', 'Hipotireoidismo', 'Conclu?da', 23, 8),
(54, '2026-02-27 15:30:00', 'Problema respirat?rio', 'Infec??o respirat?ria', 'Conclu?da', 24, 11),
(55, '2026-03-01 09:30:00', 'Casco lesionado', 'Trauma leve', 'Conclu?da', 25, 4),
(56, '2026-03-03 11:00:00', 'Problemas dent?rios', 'M? oclus?o dent?ria', 'Conclu?da', 26, 10),
(57, '2026-03-05 14:00:00', 'Fadiga', 'Anemia', 'Conclu?da', 27, 3),
(58, '2026-03-07 16:00:00', 'Perda de pelos', 'Defici?ncia nutricional', 'Conclu?da', 28, 15),
(59, '2026-03-09 10:00:00', 'Dificuldade de locomo??o', 'Doen?a Metab?lica ?ssea', 'Conclu?da', 29, 11),
(60, '2026-03-11 13:00:00', 'Nadadeiras danificadas', 'Fin Rot', 'Conclu?da', 30, 11),
(61, '2026-03-13 08:30:00', 'Perda de rendimento', 'Miopatia Equina', 'Conclu?da', 31, 12),
(62, '2026-03-15 09:00:00', 'Alergia cut?nea', 'Dermatite', 'Conclu?da', 32, 2),
(63, '2026-03-17 14:00:00', 'Perda de apetite', 'Enterite', 'Conclu?da', 33, 1),
(64, '2026-03-19 16:00:00', 'Problemas respirat?rios', 'Aspergilose', 'Conclu?da', 34, 10),
(65, '2026-03-21 11:00:00', 'Mudan?a de comportamento', 'Estresse ambiental', 'Conclu?da', 35, 11),
(66, '2026-04-01 09:00:00', 'Retorno p?s tratamento', 'Melhora cl?nica', 'Conclu?da', 14, 11),
(67, '2026-04-02 10:00:00', 'Avalia??o card?aca', 'Est?vel', 'Conclu?da', 6, 3),
(68, '2026-04-03 11:00:00', 'Retorno ortop?dico', 'Melhora parcial', 'Conclu?da', 9, 4),
(69, '2026-04-04 14:00:00', 'Controle de peso', 'Evolu??o satisfat?ria', 'Conclu?da', 10, 15),
(70, '2026-04-05 15:00:00', 'Reavalia??o dermatol?gica', 'Melhora significativa', 'Conclu?da', 4, 2),
(71, '2026-04-06 09:00:00', 'Retorno respirat?rio', 'Recuperado', 'Conclu?da', 19, 10),
(72, '2026-04-07 10:00:00', 'Reavalia??o neurol?gica', 'Sem altera??es', 'Conclu?da', 18, 10),
(73, '2026-04-08 13:00:00', 'Retorno nutricional', 'Ganho de peso adequado', 'Conclu?da', 28, 15),
(74, '2026-04-09 16:00:00', 'Acompanhamento equino', 'Est?vel', 'Conclu?da', 11, 12),
(75, '2026-04-10 11:00:00', 'Retorno oftalmol?gico', 'Alta m?dica', 'Conclu?da', 8, 6);

-- --------------------------------------------------------

--
-- Estrutura para tabela `consulta_exame`
--

CREATE TABLE `consulta_exame` (
  `id_consulta` int(11) NOT NULL,
  `id_exame` int(11) NOT NULL,
  `resultado` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `consulta_exame`
--

INSERT INTO `consulta_exame` (`id_consulta`, `id_exame`, `resultado`) VALUES
(31, 1, 'Leucocitose moderada'),
(31, 16, 'Bact?ria sens?vel ? amoxicilina'),
(32, 5, 'Sem fraturas identificadas'),
(33, 19, 'Gastrite leve confirmada'),
(34, 10, 'Processo inflamat?rio cut?neo'),
(35, 13, 'Compress?o discal observada'),
(35, 14, 'Altera??o neurol?gica leve'),
(36, 6, 'Altera??o el?trica card?aca'),
(36, 7, 'Hipertrofia ventricular observada'),
(37, 10, 'Dermatofitose confirmada'),
(38, 20, 'Conjuntivite bacteriana'),
(39, 5, 'Displasia moderada'),
(40, 17, 'Glicemia elevada'),
(41, 15, 'Altera??o hormonal compat?vel'),
(42, 5, 'Desgaste articular identificado'),
(43, 1, 'Anemia moderada'),
(44, 2, 'Hipocalcemia severa'),
(44, 3, 'Desmineraliza??o ?ssea'),
(45, 2, 'Baixos n?veis de c?lcio'),
(46, 9, 'Parasitas identificados'),
(47, 9, 'Infec??o parasit?ria'),
(48, 1, 'Processo infeccioso'),
(49, 4, 'Les?es respirat?rias compat?veis'),
(50, 16, 'Chlamydia psittaci identificada'),
(51, 7, 'Cardiomiopatia confirmada'),
(52, 5, 'Displasia leve'),
(53, 15, 'Hipotireoidismo confirmado'),
(54, 4, 'Inflama??o pulmonar'),
(55, 5, 'Trauma em casco'),
(56, 10, 'Desgaste dent?rio avan?ado'),
(57, 1, 'Anemia persistente'),
(58, 2, 'Defici?ncia nutricional'),
(59, 3, 'Doen?a Metab?lica ?ssea confirmada'),
(60, 9, 'Infec??o secund?ria'),
(61, 15, 'Altera??o muscular'),
(62, 10, 'Dermatite al?rgica'),
(63, 8, 'Enterite confirmada'),
(64, 4, 'Aspergilose confirmada'),
(66, 2, 'Recupera??o satisfat?ria'),
(67, 7, 'Par?metros card?acos est?veis'),
(70, 17, 'Perda de peso controlada'),
(73, 15, 'Par?metros est?veis'),
(75, 20, 'Alta oftalmol?gica');

-- --------------------------------------------------------

--
-- Estrutura para tabela `especialidade`
--

CREATE TABLE `especialidade` (
  `id_especialidade` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `especialidade`
--

INSERT INTO `especialidade` (`id_especialidade`, `nome`) VALUES
(11, 'Anestesiologia'),
(4, 'Cardiologia'),
(2, 'Cirurgia Veterin?ria'),
(1, 'Cl?nica Geral'),
(3, 'Dermatologia'),
(14, 'Diagn?stico por Imagem'),
(9, 'Endocrinologia'),
(13, 'Medicina de Animais Silvestres'),
(12, 'Medicina Felina'),
(6, 'Neurologia'),
(15, 'Nutri??o Animal'),
(10, 'Odontologia Veterin?ria'),
(7, 'Oftalmologia'),
(8, 'Oncologia'),
(5, 'Ortopedia');

-- --------------------------------------------------------

--
-- Estrutura para tabela `exame`
--

CREATE TABLE `exame` (
  `id_exame` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `valor` decimal(8,2) NOT NULL,
  `descricao` varchar(255) DEFAULT NULL
) ;

--
-- Despejando dados para a tabela `exame`
--

INSERT INTO `exame` (`id_exame`, `nome`, `valor`, `descricao`) VALUES
(1, 'Hemograma Completo', 80.00, 'An?lise completa das c?lulas sangu?neas'),
(2, 'Bioqu?mico Sangu?neo', 95.00, 'Avalia??o das fun??es hep?tica e renal'),
(3, 'Ultrassonografia Abdominal', 150.00, 'Exame de imagem do abd?men'),
(4, 'Radiografia Tor?cica', 120.00, 'Avalia??o de pulm?es e cora??o'),
(5, 'Radiografia de Membros', 110.00, 'Avalia??o ortop?dica'),
(6, 'Eletrocardiograma', 130.00, 'Monitoramento da atividade card?aca'),
(7, 'Ecocardiograma', 220.00, 'Ultrassom do cora??o'),
(8, 'Exame de Fezes', 45.00, 'Pesquisa de parasitas intestinais'),
(9, 'Exame de Urina', 50.00, 'Avalia??o do trato urin?rio'),
(10, 'Citologia Dermatol?gica', 75.00, 'Investiga??o de doen?as de pele'),
(11, 'Teste para Leishmaniose', 90.00, 'Detec??o de leishmaniose canina'),
(12, 'Teste FIV/FELV', 100.00, 'Detec??o de doen?as virais felinas'),
(13, 'Tomografia Computadorizada', 450.00, 'Diagn?stico por imagem avan?ado'),
(14, 'Resson?ncia Magn?tica', 800.00, 'Avalia??o detalhada de tecidos e ?rg?os'),
(15, 'Perfil Hormonal', 140.00, 'Avalia??o endocrinol?gica'),
(16, 'Cultura Bacteriana', 120.00, 'Identifica??o de bact?rias e sensibilidade a antibi?ticos'),
(17, 'Dosagem de Glicose', 40.00, 'Avalia??o dos n?veis de glicose sangu?nea'),
(18, 'Teste de Gravidez', 85.00, 'Confirma??o de gesta??o em f?meas'),
(19, 'Endoscopia Digestiva', 350.00, 'Visualiza??o interna do sistema digest?rio'),
(20, 'Exame Oftalmol?gico Completo', 180.00, 'Avalia??o da sa?de ocular');

-- --------------------------------------------------------

--
-- Estrutura para tabela `medicamento`
--

CREATE TABLE `medicamento` (
  `id_medicamento` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `fabricante` varchar(100) NOT NULL,
  `estoque` int(11) NOT NULL,
  `valor` decimal(8,2) NOT NULL
) ;

--
-- Despejando dados para a tabela `medicamento`
--

INSERT INTO `medicamento` (`id_medicamento`, `nome`, `fabricante`, `estoque`, `valor`) VALUES
(1, 'Carprofeno 25mg', 'Zoetis', 50, 89.90),
(2, 'Carprofeno 75mg', 'Zoetis', 40, 119.90),
(3, 'Meloxicam 0,5mg', 'Ourofino', 60, 45.00),
(4, 'Meloxicam 2mg', 'Ourofino', 45, 68.00),
(5, 'Dipirona Veterin?ria', 'Vetnil', 80, 25.50),
(6, 'Tramadol 50mg', 'Agener Uni?o', 35, 54.90),
(7, 'Amoxicilina 250mg', 'Syntec', 70, 39.90),
(8, 'Amoxicilina 500mg', 'Syntec', 55, 59.90),
(9, 'Cefalexina 300mg', 'Vetnil', 40, 48.90),
(10, 'Doxiciclina 100mg', 'Ourofino', 50, 64.90),
(11, 'Metronidazol 250mg', 'Vetnil', 45, 35.90),
(12, 'Omeprazol 10mg', 'Agener Uni?o', 65, 22.90),
(13, 'Prednisolona 20mg', 'Vetnil', 70, 28.90),
(14, 'Furosemida 40mg', 'Ourofino', 40, 32.90),
(15, 'Benazepril 5mg', 'Elanco', 25, 75.00),
(16, 'Atenolol 25mg', 'Elanco', 20, 42.00),
(17, 'Insulina Caninsulin', 'MSD', 18, 135.00),
(18, 'Amitriptilina 25mg', 'Agener Uni?o', 30, 38.50),
(19, 'Fluoxetina 20mg', 'Agener Uni?o', 25, 44.00),
(20, 'Gabapentina 300mg', 'Vetnil', 35, 82.90),
(21, 'Ivermectina', 'Ourofino', 60, 18.90),
(22, 'Moxidectina', 'Zoetis', 45, 34.90),
(23, 'Albendazol', 'Vetnil', 70, 16.90),
(24, 'Praziquantel', 'Ourofino', 55, 28.90),
(25, 'Simparic 20mg', 'Zoetis', 40, 89.90),
(26, 'NexGard 28mg', 'Boehringer', 35, 92.90),
(27, 'Bravecto 250mg', 'MSD', 30, 139.90),
(28, 'Frontline Spray', 'Boehringer', 20, 79.90),
(29, 'Otomax', 'MSD', 25, 58.90),
(30, 'Dermotrat Creme', 'Ourofino', 22, 47.50);

-- --------------------------------------------------------

--
-- Estrutura para tabela `prescricao`
--

CREATE TABLE `prescricao` (
  `id_prescricao` int(11) NOT NULL,
  `dosagem` varchar(100) NOT NULL,
  `frequencia` varchar(100) NOT NULL,
  `duracao_dias` int(11) NOT NULL,
  `id_consulta` int(11) NOT NULL,
  `id_medicamento` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `prescricao`
--

INSERT INTO `prescricao` (`id_prescricao`, `dosagem`, `frequencia`, `duracao_dias`, `id_consulta`, `id_medicamento`) VALUES
(1, '1 comprimido', '12/12h', 10, 31, 7),
(2, '1 comprimido', '24/24h', 7, 32, 1),
(3, '1 comprimido', '12/12h', 14, 33, 12),
(4, 'Aplica??o t?pica', '24/24h', 14, 34, 30),
(5, '1 c?psula', '8/8h', 15, 35, 20),
(6, '1 comprimido', '24/24h', 30, 36, 16),
(7, '1 comprimido', '24/24h', 21, 37, 13),
(8, 'Col?rio 2 gotas', '8/8h', 10, 38, 10),
(9, '1 comprimido', '12/12h', 30, 39, 1),
(10, '1 comprimido', '24/24h', 60, 40, 18),
(11, '2 comprimidos', '24/24h', 30, 41, 16),
(12, '1 comprimido', '24/24h', 20, 42, 14),
(13, '1 comprimido', '12/12h', 15, 43, 7),
(14, 'Conforme orienta??o', '24/24h', 60, 44, 22),
(15, 'Conforme orienta??o', '24/24h', 30, 45, 3),
(16, 'Conforme orienta??o', '24/24h', 14, 46, 23),
(17, 'Conforme orienta??o', '24/24h', 10, 47, 21),
(18, '1 dose', '24/24h', 28, 48, 27),
(19, '1 dose', '24/24h', 21, 49, 8),
(20, '1 comprimido', '12/12h', 14, 50, 7),
(21, '1 comprimido', '24/24h', 60, 51, 15),
(22, '1 comprimido', '12/12h', 30, 52, 1),
(23, '1 comprimido', '24/24h', 90, 53, 16),
(24, '1 comprimido', '12/12h', 10, 54, 7),
(25, 'Conforme orienta??o', '24/24h', 14, 55, 1),
(26, 'Conforme orienta??o', '24/24h', 30, 56, 12),
(27, '1 comprimido', '12/12h', 21, 57, 7),
(28, 'Suplementa??o', '24/24h', 30, 58, 3),
(29, 'Conforme orienta??o', '24/24h', 60, 59, 22),
(30, '1 comprimido', '24/24h', 14, 62, 13);

-- --------------------------------------------------------

--
-- Estrutura para tabela `prontuario`
--

CREATE TABLE `prontuario` (
  `id_prontuario` int(11) NOT NULL,
  `historico_clinico` text DEFAULT NULL,
  `alergias` text DEFAULT NULL,
  `observacoes` text DEFAULT NULL,
  `id_animal` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `prontuario`
--

INSERT INTO `prontuario` (`id_prontuario`, `historico_clinico`, `alergias`, `observacoes`, `id_animal`) VALUES
(1, 'Vacina??o em dia', 'Nenhuma', 'Animal saud?vel', 1),
(2, 'Hist?rico de otite', 'Nenhuma', 'Necessita limpeza peri?dica das orelhas', 2),
(3, 'Gastrite recorrente', 'Frango', 'Dieta gastrointestinal', 3),
(4, 'Cirurgia ortop?dica pr?via', 'Nenhuma', 'Evitar exerc?cios intensos', 4),
(5, 'H?rnia de disco leve', 'Nenhuma', 'Acompanhamento neurol?gico anual', 5),
(6, 'Cardiomiopatia diagnosticada', 'Nenhuma', 'Monitoramento card?aco semestral', 6),
(7, 'Dermatite al?rgica', 'P?len', 'Uso frequente de shampoo terap?utico', 7),
(8, 'Conjuntivite recorrente', 'Nenhuma', 'Avalia??o oftalmol?gica peri?dica', 8),
(9, 'Displasia coxofemoral', 'Nenhuma', 'Controle de peso recomendado', 9),
(10, 'Obesidade', 'Nenhuma', 'Plano nutricional em andamento', 10),
(11, 'S?ndrome de Cushing Equina', 'Nenhuma', 'Monitoramento hormonal', 11),
(12, 'Artrite', 'Nenhuma', 'Uso eventual de anti-inflamat?rios', 12),
(13, 'Anemia pr?via', 'Nenhuma', 'Acompanhamento hematol?gico', 13),
(14, 'Doen?a Metab?lica ?ssea', 'Nenhuma', 'Suplementa??o de c?lcio', 14),
(15, 'Hipocalcemia', 'Nenhuma', 'Acompanhamento nutricional', 15),
(16, 'Doen?a do Veludo', 'Nenhuma', 'Qualidade da ?gua monitorada', 16),
(17, 'Infec??o parasit?ria pr?via', 'Nenhuma', 'Tratamento conclu?do', 17),
(18, 'Encefalitozoonose', 'Nenhuma', 'Monitoramento neurol?gico', 18),
(19, 'Aspergilose', 'Nenhuma', 'Ambiente deve permanecer seco', 19),
(20, 'Psitacose', 'Nenhuma', 'Acompanhamento respirat?rio', 20),
(21, 'Cardiomiopatia Hipertr?fica', 'Nenhuma', 'Avalia??es card?acas peri?dicas', 21),
(22, 'Displasia de quadril', 'Nenhuma', 'Fisioterapia recomendada', 22),
(23, 'Hipotireoidismo', 'Nenhuma', 'Uso cont?nuo de medica??o', 23),
(24, 'Infec??o respirat?ria recorrente', 'Nenhuma', 'Evitar mudan?as bruscas de temperatura', 24),
(25, 'Trauma em casco', 'Nenhuma', 'Acompanhamento ortop?dico', 25),
(26, 'M? oclus?o dent?ria', 'Nenhuma', 'Desgaste dent?rio peri?dico', 26),
(27, 'Anemia', 'Nenhuma', 'Avalia??o semestral', 27),
(28, 'Defici?ncia nutricional', 'Nenhuma', 'Suplementa??o alimentar', 28),
(29, 'Doen?a Metab?lica ?ssea', 'Nenhuma', 'Necessita exposi??o UVB controlada', 29),
(30, 'Fin Rot', 'Nenhuma', 'Controle rigoroso da qualidade da ?gua', 30),
(31, 'Miopatia Equina', 'Nenhuma', 'Atividade f?sica controlada', 31),
(32, 'Dermatite', 'Picadas de insetos', 'Acompanhamento dermatol?gico', 32),
(33, 'Enterite', 'Nenhuma', 'Dieta espec?fica prescrita', 33),
(34, 'Aspergilose', 'Nenhuma', 'Avalia??o respirat?ria frequente', 34),
(35, 'Estresse ambiental', 'Nenhuma', 'Enriquecimento ambiental recomendado', 35);

-- --------------------------------------------------------

--
-- Estrutura para tabela `tutor`
--

CREATE TABLE `tutor` (
  `id_tutor` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `cpf` char(11) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `endereco` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tutor`
--

INSERT INTO `tutor` (`id_tutor`, `nome`, `cpf`, `telefone`, `email`, `endereco`) VALUES
(1, 'Jo?o Silva', '12345678901', '38999990001', 'joao.silva@email.com', 'Rua das Flores, 100'),
(2, 'Maria Souza', '12345678902', '38999990002', 'maria.souza@email.com', 'Av. Brasil, 250'),
(3, 'Carlos Oliveira', '12345678903', '38999990003', 'carlos.oliveira@email.com', 'Rua Central, 78'),
(4, 'Ana Pereira', '12345678904', '38999990004', 'ana.pereira@email.com', 'Rua do Com?rcio, 45'),
(5, 'Lucas Santos', '12345678905', '38999990005', 'lucas.santos@email.com', 'Av. Minas Gerais, 120'),
(6, 'Fernanda Lima', '12345678906', '38999990006', 'fernanda.lima@email.com', 'Rua das Ac?cias, 88'),
(7, 'Rafael Costa', '12345678907', '38999990007', 'rafael.costa@email.com', 'Rua S?o Jos?, 315'),
(8, 'Juliana Rocha', '12345678908', '38999990008', 'juliana.rocha@email.com', 'Av. Independ?ncia, 55'),
(9, 'Marcos Almeida', '12345678909', '38999990009', 'marcos.almeida@email.com', 'Rua da Paz, 210'),
(10, 'Patr?cia Gomes', '12345678910', '38999990010', 'patricia.gomes@email.com', 'Rua Bela Vista, 99'),
(11, 'Ricardo Martins', '12345678911', '38999990011', 'ricardo.martins@email.com', 'Av. JK, 450'),
(12, 'Camila Barbosa', '12345678912', '38999990012', 'camila.barbosa@email.com', 'Rua Santa Rita, 67'),
(13, 'Gustavo Ribeiro', '12345678913', '38999990013', 'gustavo.ribeiro@email.com', 'Rua dos Ip?s, 144'),
(14, 'Beatriz Fernandes', '12345678914', '38999990014', 'beatriz.fernandes@email.com', 'Av. das Palmeiras, 500'),
(15, 'Thiago Carvalho', '12345678915', '38999990015', 'thiago.carvalho@email.com', 'Rua Amazonas, 180');

-- --------------------------------------------------------

--
-- Estrutura para tabela `veterinario`
--

CREATE TABLE `veterinario` (
  `id_veterinario` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `crmv` varchar(20) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `status` char(1) NOT NULL DEFAULT 'A'
) ;

--
-- Despejando dados para a tabela `veterinario`
--

INSERT INTO `veterinario` (`id_veterinario`, `nome`, `crmv`, `telefone`, `email`, `status`) VALUES
(1, 'Dr. Andr? Martins', 'CRMV1001', '38998880001', 'andre.martins@vetcare.com', 'A'),
(2, 'Dra. Camila Rocha', 'CRMV1002', '38998880002', 'camila.rocha@vetcare.com', 'A'),
(3, 'Dr. Felipe Souza', 'CRMV1003', '38998880003', 'felipe.souza@vetcare.com', 'A'),
(4, 'Dra. Juliana Costa', 'CRMV1004', '38998880004', 'juliana.costa@vetcare.com', 'A'),
(5, 'Dr. Ricardo Lima', 'CRMV1005', '38998880005', 'ricardo.lima@vetcare.com', 'A'),
(6, 'Dra. Patr?cia Gomes', 'CRMV1006', '38998880006', 'patricia.gomes@vetcare.com', 'A'),
(7, 'Dr. Marcelo Oliveira', 'CRMV1007', '38998880007', 'marcelo.oliveira@vetcare.com', 'A'),
(8, 'Dra. Fernanda Alves', 'CRMV1008', '38998880008', 'fernanda.alves@vetcare.com', 'A'),
(9, 'Dr. Bruno Ribeiro', 'CRMV1009', '38998880009', 'bruno.ribeiro@vetcare.com', 'A'),
(10, 'Dra. Larissa Santos', 'CRMV1010', '38998880010', 'larissa.santos@vetcare.com', 'A'),
(11, 'Dr. Gustavo Pereira', 'CRMV1011', '38998880011', 'gustavo.pereira@vetcare.com', 'I'),
(12, 'Dra. Renata Barbosa', 'CRMV1012', '38998880012', 'renata.barbosa@vetcare.com', 'A'),
(13, 'Dr. Thiago Carvalho', 'CRMV1013', '38998880013', 'thiago.carvalho@vetcare.com', 'A'),
(14, 'Dra. Vanessa Mendes', 'CRMV1014', '38998880014', 'vanessa.mendes@vetcare.com', 'A'),
(15, 'Dr. Eduardo Fernandes', 'CRMV1015', '38998880015', 'eduardo.fernandes@vetcare.com', 'I');

-- --------------------------------------------------------

--
-- Estrutura para tabela `veterinario_especialidade`
--

CREATE TABLE `veterinario_especialidade` (
  `id_veterinario` int(11) NOT NULL,
  `id_especialidade` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `veterinario_especialidade`
--

INSERT INTO `veterinario_especialidade` (`id_veterinario`, `id_especialidade`) VALUES
(1, 1),
(1, 2),
(2, 3),
(2, 10),
(3, 4),
(3, 14),
(4, 2),
(4, 5),
(5, 6),
(5, 13),
(6, 7),
(6, 14),
(7, 2),
(7, 8),
(8, 9),
(8, 15),
(9, 2),
(9, 11),
(10, 1),
(10, 12),
(11, 6),
(11, 13),
(12, 4),
(12, 14),
(13, 9),
(13, 15),
(14, 3),
(14, 5),
(15, 12),
(15, 13);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `animal`
--
ALTER TABLE `animal`
  ADD PRIMARY KEY (`id_animal`),
  ADD KEY `fk_animal_tutor` (`id_tutor`);

--
-- Índices de tabela `consulta`
--
ALTER TABLE `consulta`
  ADD PRIMARY KEY (`id_consulta`),
  ADD KEY `fk_consulta_animal` (`id_animal`),
  ADD KEY `fk_consulta_veterinario` (`id_veterinario`);

--
-- Índices de tabela `consulta_exame`
--
ALTER TABLE `consulta_exame`
  ADD PRIMARY KEY (`id_consulta`,`id_exame`),
  ADD KEY `fk_ce_exame` (`id_exame`);

--
-- Índices de tabela `especialidade`
--
ALTER TABLE `especialidade`
  ADD PRIMARY KEY (`id_especialidade`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Índices de tabela `exame`
--
ALTER TABLE `exame`
  ADD PRIMARY KEY (`id_exame`);

--
-- Índices de tabela `medicamento`
--
ALTER TABLE `medicamento`
  ADD PRIMARY KEY (`id_medicamento`);

--
-- Índices de tabela `prescricao`
--
ALTER TABLE `prescricao`
  ADD PRIMARY KEY (`id_prescricao`),
  ADD KEY `fk_prescricao_consulta` (`id_consulta`),
  ADD KEY `fk_prescricao_medicamento` (`id_medicamento`);

--
-- Índices de tabela `prontuario`
--
ALTER TABLE `prontuario`
  ADD PRIMARY KEY (`id_prontuario`),
  ADD UNIQUE KEY `id_animal` (`id_animal`);

--
-- Índices de tabela `tutor`
--
ALTER TABLE `tutor`
  ADD PRIMARY KEY (`id_tutor`),
  ADD UNIQUE KEY `cpf` (`cpf`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `veterinario`
--
ALTER TABLE `veterinario`
  ADD PRIMARY KEY (`id_veterinario`),
  ADD UNIQUE KEY `crmv` (`crmv`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `veterinario_especialidade`
--
ALTER TABLE `veterinario_especialidade`
  ADD PRIMARY KEY (`id_veterinario`,`id_especialidade`),
  ADD KEY `fk_ve_especialidade` (`id_especialidade`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `animal`
--
ALTER TABLE `animal`
  MODIFY `id_animal` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `consulta`
--
ALTER TABLE `consulta`
  MODIFY `id_consulta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT de tabela `especialidade`
--
ALTER TABLE `especialidade`
  MODIFY `id_especialidade` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de tabela `exame`
--
ALTER TABLE `exame`
  MODIFY `id_exame` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `medicamento`
--
ALTER TABLE `medicamento`
  MODIFY `id_medicamento` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `prescricao`
--
ALTER TABLE `prescricao`
  MODIFY `id_prescricao` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT de tabela `prontuario`
--
ALTER TABLE `prontuario`
  MODIFY `id_prontuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT de tabela `tutor`
--
ALTER TABLE `tutor`
  MODIFY `id_tutor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de tabela `veterinario`
--
ALTER TABLE `veterinario`
  MODIFY `id_veterinario` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `animal`
--
ALTER TABLE `animal`
  ADD CONSTRAINT `fk_animal_tutor` FOREIGN KEY (`id_tutor`) REFERENCES `tutor` (`id_tutor`) ON UPDATE CASCADE;

--
-- Restrições para tabelas `consulta`
--
ALTER TABLE `consulta`
  ADD CONSTRAINT `fk_consulta_animal` FOREIGN KEY (`id_animal`) REFERENCES `animal` (`id_animal`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_consulta_veterinario` FOREIGN KEY (`id_veterinario`) REFERENCES `veterinario` (`id_veterinario`) ON UPDATE CASCADE;

--
-- Restrições para tabelas `consulta_exame`
--
ALTER TABLE `consulta_exame`
  ADD CONSTRAINT `fk_ce_consulta` FOREIGN KEY (`id_consulta`) REFERENCES `consulta` (`id_consulta`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ce_exame` FOREIGN KEY (`id_exame`) REFERENCES `exame` (`id_exame`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `prescricao`
--
ALTER TABLE `prescricao`
  ADD CONSTRAINT `fk_prescricao_consulta` FOREIGN KEY (`id_consulta`) REFERENCES `consulta` (`id_consulta`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_prescricao_medicamento` FOREIGN KEY (`id_medicamento`) REFERENCES `medicamento` (`id_medicamento`) ON UPDATE CASCADE;

--
-- Restrições para tabelas `prontuario`
--
ALTER TABLE `prontuario`
  ADD CONSTRAINT `fk_prontuario_animal` FOREIGN KEY (`id_animal`) REFERENCES `animal` (`id_animal`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `veterinario_especialidade`
--
ALTER TABLE `veterinario_especialidade`
  ADD CONSTRAINT `fk_ve_especialidade` FOREIGN KEY (`id_especialidade`) REFERENCES `especialidade` (`id_especialidade`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ve_veterinario` FOREIGN KEY (`id_veterinario`) REFERENCES `veterinario` (`id_veterinario`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
