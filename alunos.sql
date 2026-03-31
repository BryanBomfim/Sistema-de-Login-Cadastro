-- phpMyAdmin SQL Dump
-- version 4.0.4.2
-- http://www.phpmyadmin.net
--
-- Máquina: localhost
-- Data de Criação: 31-Mar-2026 às 14:29
-- Versão do servidor: 5.6.13
-- versão do PHP: 5.4.17

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Base de Dados: `banco`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `alunos`
--

CREATE TABLE IF NOT EXISTS `alunos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) DEFAULT NULL,
  `rm` char(8) DEFAULT NULL,
  `senha` varchar(100) DEFAULT NULL,
  `curso` varchar(100) DEFAULT NULL,
  `ano` varchar(10) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rm_2` (`rm`),
  KEY `rm` (`rm`),
  KEY `senha` (`senha`),
  KEY `rm_3` (`rm`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=20 ;

--
-- Extraindo dados da tabela `alunos`
--

INSERT INTO `alunos` (`id`, `nome`, `rm`, `senha`, `curso`, `ano`, `foto`) VALUES
(16, 'satoro gojo', '24000', '123', 'Informatica para Internet', '3', '../uploads/69cbd7c284ec4satoro.jpg'),
(17, 'megumi', '24001', '123', 'ADM', '3', '../uploads/69cbd3b408d7c_megumi.jpg'),
(18, 'sukuna', '24002', '123', 'Meio Ambiente', '3', '../uploads/69cbd56566f1e_sukuna.jpg'),
(19, 'jojo', '3202', '123', 'Informatica para Internet', '3', '../uploads/69cbd85c192begata.jpg');

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
