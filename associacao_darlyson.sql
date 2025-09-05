-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 05/09/2025 às 14:32
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `associacao_darlyson`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `associados`
--

CREATE TABLE `associados` (
  `id_associado` int(11) NOT NULL,
  `nome_completo` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `cpf` varchar(11) NOT NULL,
  `cidade` varchar(255) NOT NULL,
  `comunidade` varchar(255) NOT NULL,
  `cep` varchar(8) NOT NULL,
  `data_associado` date NOT NULL,
  `telefone` varchar(15) NOT NULL,
  `profissao` varchar(255) NOT NULL,
  `e_mail` varchar(225) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `associados`
--

INSERT INTO `associados` (`id_associado`, `nome_completo`, `email`, `cpf`, `cidade`, `comunidade`, `cep`, `data_associado`, `telefone`, `profissao`, `e_mail`) VALUES
(1, 'DARLYSON', '', '0000000000', 'Piaui', 'Roda Grande', '39087000', '2025-08-06', '3899999999', 'trabalhador ruraol', 'darlyson@gmail.com'),
(2, 'CARLUS', '', '6573428976', 'Pernambuco', 'Riacho Fundo', '78965400', '2035-09-17', '3899956443', 'engenheiro civil', 'carlus@gmail.com'),
(3, 'MOISES', '', '6488563729', 'Bahia', 'Cerra dos Piais', '79654356', '0000-00-00', '9999', 'professor', 'moises@gmail.com'),
(4, 'DARLYSON', '', '0000000000', 'Piaui', 'Roda Grande', '39087000', '2025-08-06', '3899999999', 'trabalhador ruraol', 'darlyson@gmail.com'),
(5, 'CARLUS', '', '6573428976', 'Pernambuco', 'Riacho Fundo', '78965400', '2035-09-17', '3899956443', 'engenheiro civil', 'carlus@gmail.com'),
(6, 'MOISES', '', '6488563729', 'Bahia', 'Cerra dos Piais', '79654356', '2026-10-08', '389999886597', 'professor', 'moises@gmail.com'),
(7, 'JAIR BOLSONARO', '', '64764274267', 'Mato Grosso', 'Aruarera', '78965409', '2054-12-10', '389999886597', 'presidente', 'jair@gmail.com'),
(8, 'LUIZ INACIO', '', '64764274269', 'Rio de Janeiro', 'Morro do Dende', '78965809', '2034-04-25', '389999456597', 'ex presidente', 'luiz@gmail.com');

-- --------------------------------------------------------

--
-- Estrutura para tabela `contribuicao`
--

CREATE TABLE `contribuicao` (
  `id_contribuicao` int(11) NOT NULL,
  `data_vencimento` date NOT NULL,
  `valor_pago` float NOT NULL,
  `mes_e_ano_referencia` date NOT NULL,
  `pendencia` varchar(255) NOT NULL,
  `data_pagamento` date NOT NULL,
  `status` varchar(255) NOT NULL,
  `id_associado` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `contribuicao`
--

INSERT INTO `contribuicao` (`id_contribuicao`, `data_vencimento`, `valor_pago`, `mes_e_ano_referencia`, `pendencia`, `data_pagamento`, `status`, `id_associado`) VALUES
(1, '2015-10-08', 20, '2010-12-25', 'possui', '2012-07-03', 'não pago', 1),
(2, '2025-11-08', 400, '2034-10-06', 'não possui', '2025-02-03', 'pago', 2),
(3, '2014-01-08', 300, '2610-08-12', 'possui', '2012-02-03', 'pago', 3),
(4, '2000-07-08', 20, '1970-10-22', 'não possui', '2014-02-23', 'pago', 4),
(5, '0000-00-00', 255, '3015-12-09', 'não possui', '2016-04-13', 'pago', 5);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `associados`
--
ALTER TABLE `associados`
  ADD PRIMARY KEY (`id_associado`);

--
-- Índices de tabela `contribuicao`
--
ALTER TABLE `contribuicao`
  ADD PRIMARY KEY (`id_contribuicao`),
  ADD KEY `id_associado` (`id_associado`);

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `contribuicao`
--
ALTER TABLE `contribuicao`
  ADD CONSTRAINT `contribuicao_ibfk_1` FOREIGN KEY (`id_associado`) REFERENCES `associados` (`id_associado`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
