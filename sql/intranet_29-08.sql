/*
 Navicat Premium Dump SQL

 Source Server         : MYSQL LOCAL
 Source Server Type    : MySQL
 Source Server Version : 80030 (8.0.30)
 Source Host           : localhost:3306
 Source Schema         : intranet

 Target Server Type    : MySQL
 Target Server Version : 80030 (8.0.30)
 File Encoding         : 65001

 Date: 29/08/2025 15:29:44
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for acesso
-- ----------------------------
DROP TABLE IF EXISTS `acesso`;
CREATE TABLE `acesso`  (
  `id_acesso` int NOT NULL,
  `id_usuario` int NOT NULL,
  `id_layout` int NOT NULL,
  `acesso` varchar(5) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `inclusao` varchar(5) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `exclusao` varchar(5) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `alteracao` varchar(5) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `consulta` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `impressao` varchar(5) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id_acesso`, `id_usuario`, `id_layout`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of acesso
-- ----------------------------
INSERT INTO `acesso` VALUES (1, 4, 1, '1', '1', '1', '1', '1', '1');
INSERT INTO `acesso` VALUES (2, 4, 2, '1', '1', '1', '1', '1', '1');
INSERT INTO `acesso` VALUES (3, 4, 3, '1', '1', '1', '1', '1', '1');
INSERT INTO `acesso` VALUES (4, 4, 4, '1', '1', '1', '1', '1', '1');
INSERT INTO `acesso` VALUES (5, 4, 5, '1', '1', '1', '1', '1', '1');
INSERT INTO `acesso` VALUES (6, 4, 6, '1', '1', '1', '1', '1', '1');
INSERT INTO `acesso` VALUES (7, 4, 7, '1', '1', '1', '1', '1', '1');

-- ----------------------------
-- Table structure for cargos
-- ----------------------------
DROP TABLE IF EXISTS `cargos`;
CREATE TABLE `cargos`  (
  `id_cargo` int NOT NULL AUTO_INCREMENT,
  `cargo` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `descricao` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` enum('Ativo','Inativo','') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'Ativo',
  `criado` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `alterado` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `excluido` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_cargo`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cargos
-- ----------------------------
INSERT INTO `cargos` VALUES (4, 'Gestor de RH', 'Responsável por gerenciar processos de recursos humanos, incluindo recrutamento, treinamento e desenvolvimento da equipe.', 'Ativo', '2025-07-22 11:31:32', '2025-07-30 13:55:42', NULL);
INSERT INTO `cargos` VALUES (5, 'Desenvolvedor FullStack Pl', 'Responsável por planejar e implementar soluções full-stack, garantindo a integração e funcionalidade dos sistemas da empresa.', 'Ativo', '2025-07-22 11:31:32', '2025-07-31 09:05:25', NULL);
INSERT INTO `cargos` VALUES (6, 'Analista GIS Sr', 'Responsável por liderar projetos de análise geográfica e suporte avançado em sistemas GIS, garantindo precisão e eficiência.', 'Ativo', '2025-07-22 11:31:32', '2025-07-30 09:57:15', NULL);
INSERT INTO `cargos` VALUES (7, 'Analista', 'Responsável por gerenciar e manter a infraestrutura de TI, garantindo o funcionamento e a segurança dos sistemas e redes da empresa.', 'Ativo', '2025-07-22 11:31:32', '2025-07-30 09:56:03', NULL);
INSERT INTO `cargos` VALUES (8, 'Gestor de Suprimentos', 'Responsável por coordenar a gestão de suprimentos, assegurando a aquisição eficiente de materiais e serviços para atender às necessidades da empresa.', 'Ativo', '2025-07-30 09:33:26', '2025-07-30 10:01:30', NULL);
INSERT INTO `cargos` VALUES (11, 'Aux. Administrativo', 'Responsável por auxiliar nas atividades administrativas, como organização de documentos e suporte às operações da empresa.', 'Ativo', '2025-07-30 10:53:25', '2025-07-30 10:53:25', '2025-07-30 10:53:25');
INSERT INTO `cargos` VALUES (12, 'Desenvolvedor FullStack Jr', 'Responsável por desenvolver e manter aplicações e aprendizado em tecnologias full-stack.', 'Ativo', '2025-07-31 09:03:18', '2025-07-31 09:03:18', '2025-07-31 09:03:18');

-- ----------------------------
-- Table structure for cliente
-- ----------------------------
DROP TABLE IF EXISTS `cliente`;
CREATE TABLE `cliente`  (
  `id_cliente` int NOT NULL,
  `nome` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `endereco` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `telefone` char(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `foto` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `dt_inclusao` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `dt_alteracao` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `dt_delete` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id_cliente`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cliente
-- ----------------------------
INSERT INTO `cliente` VALUES (1, 'Marcos Miranda', 'Av. Paulista', '11 96758-7988', 'active', NULL, '2024-09-17 18:43:55', '2025-02-25 11:50:35', '2025-02-25 11:50:35', 'xpto@uol.com.br');
INSERT INTO `cliente` VALUES (2, 'Long Chen', 'Rua Oscar Freire', '11 96758-7988', 'inactive', NULL, '2024-09-17 22:43:44', '2025-02-25 11:51:00', '2025-02-25 11:51:00', 'testetese@hotmail.com');
INSERT INTO `cliente` VALUES (3, 'Katusit M. G Ltda.', 'Rua Augusta', '11 96758-7988', 'active', NULL, '2024-09-19 06:43:35', '2025-02-25 11:51:08', '2025-02-25 11:51:08', 'testeuol@hotmail.com');
INSERT INTO `cliente` VALUES (4, 'Ricardo Oliveira', 'Rua Santo Irineu', '11 96758-7988', 'active', NULL, '2025-02-25 09:39:58', '2025-02-25 11:51:15', '2025-02-25 11:51:15', 'marcelocastilho@hotmail.com');
INSERT INTO `cliente` VALUES (5, 'Mariana Santos', 'Av. Ricardo Jaffet', '11 96758-7988', 'active', NULL, '2025-02-25 09:41:03', '2025-02-25 11:51:16', '2025-02-25 11:51:16', 'castilhomcw@hotmail.com');
INSERT INTO `cliente` VALUES (6, 'Carlos Mendes', 'Rua Augusta', '11 96758-7988', 'inactive', NULL, '2025-02-25 09:42:47', '2025-02-25 11:51:24', '2025-02-25 11:51:24', 'lucas@smartsky.com.br');
INSERT INTO `cliente` VALUES (7, 'Katusit M. G Ltda.', 'Rua Santo Irineu', '11 96758-7988', 'active', NULL, '2025-02-25 09:43:05', '2025-02-25 11:50:38', '2025-02-25 11:50:38', 'xpto@uol.com.br');
INSERT INTO `cliente` VALUES (8, 'Marcos Miranda', 'Rua Oscar Freire', '11 96758-7988', 'inactive', NULL, '2025-02-25 09:43:24', '2025-02-25 11:50:38', '2025-02-25 11:50:38', 'xpto@uol.com.br');

-- ----------------------------
-- Table structure for departamentos
-- ----------------------------
DROP TABLE IF EXISTS `departamentos`;
CREATE TABLE `departamentos`  (
  `id_departamento` int NOT NULL AUTO_INCREMENT,
  `departamento` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `descricao` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` enum('Ativo','Inativo') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'Ativo',
  `criado` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `alterado` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `excluido` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_departamento`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of departamentos
-- ----------------------------
INSERT INTO `departamentos` VALUES (1, 'Recursos Humanos', 'Gestão estratégica de pessoas, processos organizacionais e desenvolvimento de equipes.', 'Ativo', '2025-06-13 15:23:14', '2025-07-30 11:46:27', NULL);
INSERT INTO `departamentos` VALUES (2, 'Tecnologia e Infraestrutura', 'Desenvolvimento de software e manutenção de infraestrutura tecnológica.', 'Ativo', '2025-06-16 14:09:32', '2025-07-30 11:47:01', NULL);
INSERT INTO `departamentos` VALUES (3, 'Financeiro', 'Controle financeiro, contabilidade e análise de desempenho econômico.', 'Ativo', '2025-06-16 13:41:41', '2025-07-30 11:47:12', NULL);
INSERT INTO `departamentos` VALUES (4, 'Suprimentos', 'Aquisição eficiente e gestão estratégica de materiais e serviços.', 'Ativo', '2025-06-16 14:24:03', '2025-07-30 11:47:21', NULL);
INSERT INTO `departamentos` VALUES (5, 'Administrativo', 'Suporte administrativo às operações internas e otimização de processos.', 'Ativo', '2025-06-16 13:01:23', '2025-07-30 11:47:32', NULL);
INSERT INTO `departamentos` VALUES (7, 'Almoxarifado', 'Gerenciamento de armazenamento, controle de estoque e distribuição de materiais com inventários regulares.', 'Ativo', '2025-06-16 14:14:12', '2025-07-30 11:47:41', NULL);
INSERT INTO `departamentos` VALUES (11, 'Engenharia', 'Combina ciência e criatividade para criar soluções inovadoras e projetos técnicos de alta qualidade.', 'Ativo', '2025-06-16 15:17:35', '2025-07-30 11:51:58', NULL);
INSERT INTO `departamentos` VALUES (12, 'Operações', 'Gestão e execução eficiente de processos operacionais para garantir o funcionamento da empresa.', 'Ativo', '2025-07-08 09:36:12', '2025-07-30 11:52:05', NULL);
INSERT INTO `departamentos` VALUES (17, 'Marketing', 'Desenvolvimento de estratégias de promoção e comunicação para atrair e reter clientes.', 'Ativo', '2025-07-30 13:22:55', '2025-07-30 13:46:58', NULL);

-- ----------------------------
-- Table structure for documento
-- ----------------------------
DROP TABLE IF EXISTS `documento`;
CREATE TABLE `documento`  (
  `id_documento` int NOT NULL AUTO_INCREMENT,
  `id_funcionario` int NOT NULL,
  `nome` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_as_ci NULL DEFAULT NULL,
  `descricao` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `categoria` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `nivel` enum('Público','Restrito') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'Público',
  `arquivo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `criado` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `excluido` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_documento`, `id_funcionario`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 31 CHARACTER SET = armscii8 COLLATE = armscii8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of documento
-- ----------------------------
INSERT INTO `documento` VALUES (22, 1, 'Home Office', 'Estamos enfrentando uma instabilidade na rede e por esse motivo, nosso expediente será home office hoje.', 'Recursos Humanos', 'Público', 'Recursos Humanos/1753371260167_home.jpg', '2025-07-24 15:50:07', NULL);
INSERT INTO `documento` VALUES (26, 1, 'Fotos Perfil', 'Fotos de perfil dos colaboradores do deparatmento de T.I.', 'Técnologia e Infraestrutura', 'Restrito', 'T.I/1753385961300_home.jpg', '2025-07-25 11:33:49', NULL);
INSERT INTO `documento` VALUES (27, 1, 'Internet Normalizada', 'Prezados(as),\r\n\r\nInformamos que a conexão de internet no escritório da Smart Sky já foi restabelecida e está operando normalmente.', 'Recursos Humanos', 'Público', 'Recursos Humanos/1753963624963_relatorio-cargos.pdf', '2025-07-31 10:27:30', NULL);

-- ----------------------------
-- Table structure for empresa
-- ----------------------------
DROP TABLE IF EXISTS `empresa`;
CREATE TABLE `empresa`  (
  `id_empresa` int NOT NULL,
  `empresa` varchar(100) CHARACTER SET armscii8 COLLATE armscii8_bin NULL DEFAULT NULL,
  `cnpj` varchar(100) CHARACTER SET armscii8 COLLATE armscii8_bin NULL DEFAULT NULL,
  `email` varchar(100) CHARACTER SET armscii8 COLLATE armscii8_bin NULL DEFAULT NULL,
  `telefone` varchar(50) CHARACTER SET armscii8 COLLATE armscii8_bin NULL DEFAULT NULL,
  `logo` varchar(100) CHARACTER SET armscii8 COLLATE armscii8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`id_empresa`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = armscii8 COLLATE = armscii8_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of empresa
-- ----------------------------
INSERT INTO `empresa` VALUES (1, 'Empresa ABC Ltda', '12.345.678/0001-90', 'contato@empresaabc.com.br', '(11) 3333-4444', NULL);
INSERT INTO `empresa` VALUES (2, 'Tech Solutions S.A.', '98.765.432/0001-10', 'contato@techsolutions.com', '(11) 5555-6666', NULL);
INSERT INTO `empresa` VALUES (3, 'Comercio Rapido', '45.678.901/0001-23', 'contato@comerciorapido.com.br', '(11) 7777-8888', NULL);

-- ----------------------------
-- Table structure for funcionarios
-- ----------------------------
DROP TABLE IF EXISTS `funcionarios`;
CREATE TABLE `funcionarios`  (
  `id_funcionario` int NOT NULL AUTO_INCREMENT,
  `id_departamento` int NULL DEFAULT NULL,
  `id_cargo` int(10) UNSIGNED ZEROFILL NULL DEFAULT NULL,
  `id_office` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `data_admissao` date NULL DEFAULT NULL,
  `data_demissao` date NULL DEFAULT NULL,
  `funcionario` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `telefone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `telefone_2` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `tipo_contrato` enum('CLT','PJ','EST') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `cpf` varchar(14) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `cnpj` varchar(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `razao_social` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `cep` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `endereco` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `bairro` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `cidade` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `cargo_365` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `departamento_365` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `uf` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `data_nascimento` date NULL DEFAULT NULL,
  `foto` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `descricao` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` enum('Ativo','Inativo') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'Ativo',
  `criado` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `alterado` timestamp NULL DEFAULT NULL,
  `excluido` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_funcionario`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of funcionarios
-- ----------------------------
INSERT INTO `funcionarios` VALUES (1, 2, 0000000012, '9a30a1a1-05db-4131-bd56-80a5c36ca5cb', '2025-06-02', NULL, 'Gabriel Felix', 'gabriel.felix@smartsky.tech', '(11) 99999-9999', '(11) 99999-9999', 'CLT', '123.456.789-98', '', '', '04001-030', 'Praça General Estilac Leal', 'Paraíso', 'São Paulo', 'Desenvolvedor Full Stack Júnior', 'SEHAB', 'SP', '1996-08-22', '1756492128059-programador-avatar.jpg', '', 'Ativo', '2025-08-01 15:18:06', '2025-08-29 15:28:48', NULL);
INSERT INTO `funcionarios` VALUES (8, NULL, NULL, '46acee9f-3e50-4e6d-bcc9-c4114cc2d00d', '2025-03-02', NULL, 'Anderson Oliveira', 'anderson.oliveira@smartsky.tech', '11977777712', '(11) 99999-9999', 'CLT', '123.456.789-87', '', '', '04001-030', 'Praça General Estilac Leal', 'Paraíso', 'São Paulo', 'Analista de TI', 'Tecnologia da Informação', 'SP', '1990-11-12', '1754396325098-office365.jpeg', '', 'Ativo', '2025-08-05 09:18:45', NULL, NULL);
INSERT INTO `funcionarios` VALUES (9, NULL, NULL, 'f0a79bef-6005-40b9-b59a-d81fa6e47bb5', '2025-04-02', NULL, 'David Xavier', 'david.xavier@smartsky.tech', '(11) 99999-9999', '(11) 99999-9999', 'CLT', '123.456.789-21', '', '', '04001-030', 'Praça General Estilac Leal', 'Paraíso', 'São Paulo', 'Desenvolvedor Full Stack Pleno ', 'SEHAB', 'SP', '2000-08-25', '1754655921992-office365-edit.jpeg', '', 'Ativo', '2025-08-05 09:21:23', '2025-08-08 09:25:21', NULL);
INSERT INTO `funcionarios` VALUES (10, NULL, NULL, '2cee081a-7a47-46ff-84ef-d7fc46e47ae1', '2025-03-02', NULL, 'Lucas Sette Queiroz', 'lucas.queiroz@smartsky.tech', '(11) 99999-9999', '(11) 99999-9999', 'CLT', '123.456.789-87', '', '', '04001-030', 'Praça General Estilac Leal', 'Paraíso', 'São Paulo', 'Analista de Dev. de sistema JR', 'Projeto SP-OBRAS', 'SP', '2002-07-15', '1754397999823-office365.jpeg', '', 'Inativo', '2025-08-05 09:46:39', '2025-08-06 10:10:40', NULL);

-- ----------------------------
-- Table structure for layout
-- ----------------------------
DROP TABLE IF EXISTS `layout`;
CREATE TABLE `layout`  (
  `id_layout` int NOT NULL,
  `icon` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `modulo` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `rota` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of layout
-- ----------------------------
INSERT INTO `layout` VALUES (1, 'Gauge', 'Dashboard', 'dashboard');
INSERT INTO `layout` VALUES (2, 'UsersRound', 'Funcionários', 'funcionarios');
INSERT INTO `layout` VALUES (3, 'Contact', 'Cargos', 'cargos');
INSERT INTO `layout` VALUES (4, 'Grip', 'Departamentos', 'departamentos');
INSERT INTO `layout` VALUES (5, 'User', 'Usuários', 'usuarios');
INSERT INTO `layout` VALUES (6, 'File', 'Documentos', 'documentos');
INSERT INTO `layout` VALUES (7, 'Settings', 'Configurações', 'settings');
INSERT INTO `layout` VALUES (8, 'LogOut', 'Sair', 'login');

-- ----------------------------
-- Table structure for noticias
-- ----------------------------
DROP TABLE IF EXISTS `noticias`;
CREATE TABLE `noticias`  (
  `id_noticias` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `resumo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `conteudo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `categoria` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `url_imagem` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `url_fonte` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `nome_fonte` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ativo` tinyint NOT NULL,
  `destaque` tinyint NOT NULL,
  `criado` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_noticias`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of noticias
-- ----------------------------
INSERT INTO `noticias` VALUES (2, 'Expansão da Empresa para Nova Filial', 'Nova filial em Brasília criará 50 empregos', 'Estamos orgulhosos em anunciar a abertura de nossa nova filial em Brasília. Esta expansão representa um marco importante em nossa estratégia de crescimento nacional. A nova unidade criará 50 novos empregos e atenderá clientes da região Centro-Oeste. As operações começarão no próximo trimestre.', 'Corporativo', 'https://images.pexels.com/photos/380769/pexels-photo-380769.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://www.empresa.com.br/noticia1', 'Portal Corporativo', 1, 0, '2025-07-25 16:04:37');
INSERT INTO `noticias` VALUES (3, 'Programa de Capacitação Tecnológica', 'Novo programa de capacitação em tecnologias emergentes', 'Lançamos um novo programa de capacitação em tecnologias emergentes para todos os funcionários. O programa inclui cursos de inteligência artificial, análise de dados e desenvolvimento de software. As inscrições estão abertas e os cursos começam no próximo mês.', 'Tecnologia', 'https://images.pexels.com/photos/3184291/pexels-photo-3184291.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://www.empresa.com.br/tecnologia', 'TechNews', 1, 0, '2025-07-28 08:09:04');
INSERT INTO `noticias` VALUES (5, 'Parceria com Universidade Local para Estágios', 'Parceria com universidade oferece 30 vagas de estágio', 'Firmamos uma parceria estratégica com a Universidade Federal para ofertar 30 vagas de estágio nas áreas de engenharia, administração e tecnologia da informação. O programa terá duração de 12 meses e incluirá mentorias individuais, projetos práticos e possibilidade de efetivação. Os estudantes selecionados receberão bolsa-auxílio e benefícios completos.', 'Educação', 'https://images.pexels.com/photos/1438072/pexels-photo-1438072.jpeg?auto=compress&cs=tinysrgb&w=800', 'https://www.empresa.com.br/educacao', 'Universidade Federal', 0, 1, '2025-07-28 09:19:51');

-- ----------------------------
-- Table structure for notificacao
-- ----------------------------
DROP TABLE IF EXISTS `notificacao`;
CREATE TABLE `notificacao`  (
  `id_notificacao` int NOT NULL,
  `id_departamento` int NULL DEFAULT NULL,
  `titulo` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `notificacao` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `categoria` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `prioridade` enum('Alto','Médio','Baixo') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `novo` enum('true','false') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'true',
  `criado` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_notificacao`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of notificacao
-- ----------------------------
INSERT INTO `notificacao` VALUES (1, 1, 'Nova política de home office', 'A partir de janeiro, implementaremos uma nova política de trabalho híbrido.', 'Tecnologia', 'Alto', 'true', '2025-06-09 08:40:44');
INSERT INTO `notificacao` VALUES (2, 6, 'Manutenção do sistema programada', 'Haverá manutenção programada nos sistemas. Alguns serviços podem ficar indisponíveis.', 'Tecnologia', 'Alto', 'true', '2025-06-09 08:40:44');
INSERT INTO `notificacao` VALUES (3, 1, 'Bem-vindos novos funcionários!', 'Damos as boas-vindas aos novos membros da equipe que iniciaram este mês.', 'Tecnologia', 'Médio', 'true', '2025-06-09 08:40:45');
INSERT INTO `notificacao` VALUES (4, 2, 'Treinamento obrigatório', 'Todos os colaboradores devem participar do treinamento sobre a Lei Geral de Proteção de Dados até o final do mês.', 'Tecnologia', 'Alto', 'true', '2025-06-09 08:40:45');
INSERT INTO `notificacao` VALUES (5, 6, 'Inteligência Artificial Revoluciona Medicina', 'Uma nova tecnologia de IA está transformando diagnósticos médicos com precisão de 98%. O sistema utiliza algoritmos avançados de machine learning para analisar exames de imagem e detectar anomalias que podem passar despercebidas pelo olho humano. Segundo os pesquisadores da Universidade de Stanford, esta tecnologia pode reduzir significativamente o tempo de diagnóstico e aumentar a taxa de detecção precoce de doenças. Os testes clínicos mostraram resultados promissores em diversas especialidades médicas, incluindo radiologia, dermatologia e oftalmologia. A implementação desta tecnologia em hospitais brasileiros está prevista para o próximo semestre, com potencial para revolucionar o sistema de saúde nacional.', 'Tecnologia', 'Médio', 'true', '2025-06-09 08:40:46');
INSERT INTO `notificacao` VALUES (6, 3, 'Mercado Financeiro Registra Alta Histórica', 'As ações da bolsa brasileira atingiram novo patamar recorde hoje, impulsionadas pelo setor de tecnologia e commodities. O Índice Bovespa fechou com alta de 3.2%, sendo o melhor desempenho do ano. Analistas apontam que a recuperação econômica pós-pandemia e os investimentos em infraestrutura digital são os principais fatores responsáveis por este crescimento. O setor de energia renovável também apresentou destaque, com empresas do ramo solar e eólico liderando os ganhos. Especialistas recomendam cautela aos investidores, lembrando que o mercado ainda enfrenta volatilidade devido a fatores externos como inflação global e tensões geopolíticas.', 'Tecnologia', 'Baixo', 'true', '2025-06-09 08:40:46');
INSERT INTO `notificacao` VALUES (7, 1, 'Sustentabilidade: Nova Lei Ambiental', 'O governo aprovou nova legislação que estabelece metas ambiciosas para redução de carbono até 2030. A lei prevê incentivos fiscais para empresas que adotarem práticas sustentáveis e penalidades para aquelas que não cumprirem os novos padrões ambientais. Entre as principais medidas estão a obrigatoriedade de uso de energia renovável em indústrias de grande porte, a implementação de sistemas de reciclagem obrigatórios e a criação de fundos para reflorestamento. Especialistas em meio ambiente consideram esta legislação um marco histórico para o país, podendo servir de modelo para outras nações. A implementação será gradual, com prazo de dois anos para adequação completa das empresas.', 'Tecnologia', 'Baixo', 'true', '2025-06-09 08:44:47');

-- ----------------------------
-- Table structure for notificacoes_lidas
-- ----------------------------
DROP TABLE IF EXISTS `notificacoes_lidas`;
CREATE TABLE `notificacoes_lidas`  (
  `id_usuario` int NOT NULL,
  `id_notificacao` int NOT NULL,
  `data_leitura` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_usuario`, `id_notificacao`) USING BTREE,
  INDEX `notificacao_foreingn`(`id_notificacao` ASC) USING BTREE,
  CONSTRAINT `notificacao_foreingn` FOREIGN KEY (`id_notificacao`) REFERENCES `notificacao` (`id_notificacao`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `usuario_foreingn` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = armscii8 COLLATE = armscii8_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of notificacoes_lidas
-- ----------------------------

-- ----------------------------
-- Table structure for usuario
-- ----------------------------
DROP TABLE IF EXISTS `usuario`;
CREATE TABLE `usuario`  (
  `id_usuario` int NOT NULL,
  `nome` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `usuario` char(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `password` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `nivel` enum('Usuário','Administrador') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'Administrador',
  `status` enum('Ativo','Inativo') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'Ativo',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `criado` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `alterado` timestamp NULL DEFAULT NULL,
  `excluido` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_usuario`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of usuario
-- ----------------------------

-- ----------------------------
-- Table structure for usuarios
-- ----------------------------
DROP TABLE IF EXISTS `usuarios`;
CREATE TABLE `usuarios`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_funcionario` int UNSIGNED NULL DEFAULT NULL,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `status` enum('Ativo','Inativo') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `photo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `permissions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of usuarios
-- ----------------------------
INSERT INTO `usuarios` VALUES (1, 1, 'gabriel.felix', '$2b$10$foEA0n7zKOxcVWtR.PvCF.XAfGPCW9SO1J54F2jR./teHju9sQR3a', 'Gabriel Felix', 'gabriel.felix@smartsky.tech', 'admin', 'Ativo', NULL, '\"{\\\"canViewFuncionarios\\\":true,\\\"canEditFuncionarios\\\":true,\\\"canViewPositions\\\":true,\\\"canEditPositions\\\":true,\\\"canViewDepartments\\\":true,\\\"canEditDepartments\\\":true,\\\"canViewDocuments\\\":true,\\\"canEditDocuments\\\":true,\\\"canViewNews\\\":true,\\\"canEditNews\\\":true,\\\"canViewUsers\\\":true,\\\"canEditUsers\\\":true,\\\"canViewReports\\\":false}\"');
INSERT INTO `usuarios` VALUES (4, 8, 'anderson.oliveira', '$2b$10$sGgmL2ov/RbZ7QMTs00HaugphJdNQRAFOAIOjJI5CoDz8FyC4xPy6', 'Anderson Oliveira', 'anderson.oliveira@smartsky.tech', 'user', 'Ativo', NULL, '\"{\\\"canViewFuncionarios\\\":false,\\\"canEditFuncionarios\\\":false,\\\"canViewPositions\\\":false,\\\"canEditPositions\\\":false,\\\"canViewDepartments\\\":false,\\\"canEditDepartments\\\":false,\\\"canViewDocuments\\\":false,\\\"canEditDocuments\\\":false,\\\"canViewNews\\\":false,\\\"canEditNews\\\":false,\\\"canViewUsers\\\":false,\\\"canEditUsers\\\":false,\\\"canViewReports\\\":false}\"');
INSERT INTO `usuarios` VALUES (6, 9, 'david.xavier', '$2b$10$Wi1MXF1qu1tKaOtoV01y8ehbomZCb9q486ow1P/Nygu1NxLT4R7kC', 'David Xavier', 'david.xavier@smartsky.tech', 'user', 'Ativo', NULL, '\"{\\\"canViewFuncionarios\\\":false,\\\"canEditFuncionarios\\\":false,\\\"canViewPositions\\\":false,\\\"canEditPositions\\\":false,\\\"canViewDepartments\\\":false,\\\"canEditDepartments\\\":false,\\\"canViewDocuments\\\":false,\\\"canEditDocuments\\\":false,\\\"canViewNews\\\":false,\\\"canEditNews\\\":false,\\\"canViewUsers\\\":false,\\\"canEditUsers\\\":false,\\\"canViewReports\\\":false}\"');
INSERT INTO `usuarios` VALUES (7, 10, 'lucas.sette', '$2b$10$zGzz.liCwnzaEq2GlViro.ZVi5I47ZLSISq5TvILAzp5oePjzSS0e', 'Lucas Sette Queiroz', 'lucas.queiroz@smartsky.tech', 'user', 'Ativo', NULL, '\"{\\\"canViewFuncionarios\\\":false,\\\"canEditFuncionarios\\\":false,\\\"canViewPositions\\\":false,\\\"canEditPositions\\\":false,\\\"canViewDepartments\\\":false,\\\"canEditDepartments\\\":false,\\\"canViewDocuments\\\":false,\\\"canEditDocuments\\\":false,\\\"canViewNews\\\":false,\\\"canEditNews\\\":false,\\\"canViewUsers\\\":false,\\\"canEditUsers\\\":false,\\\"canViewReports\\\":false}\"');

-- ----------------------------
-- View structure for view_acesso
-- ----------------------------
DROP VIEW IF EXISTS `view_acesso`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_acesso` AS select `acesso`.`id_acesso` AS `id_acesso`,`acesso`.`id_usuario` AS `id_usuario`,`acesso`.`id_layout` AS `id_layout`,`layout`.`modulo` AS `modulo`,`acesso`.`acesso` AS `acesso`,`acesso`.`inclusao` AS `inclusao`,`acesso`.`exclusao` AS `exclusao`,`acesso`.`alteracao` AS `alteracao`,`acesso`.`consulta` AS `consulta`,`acesso`.`impressao` AS `impressao` from (`acesso` join `layout` on((`layout`.`id_layout` = `acesso`.`id_layout`))) order by `acesso`.`id_usuario`;

-- ----------------------------
-- View structure for view_cargos
-- ----------------------------
DROP VIEW IF EXISTS `view_cargos`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_cargos` AS select `cargos`.`id_cargo` AS `id_cargo`,`cargos`.`cargo` AS `cargo`,`cargos`.`descricao` AS `descricao`,`cargos`.`status` AS `status`,`cargos`.`criado` AS `criado`,`cargos`.`alterado` AS `alterado`,`cargos`.`excluido` AS `excluido` from `cargos` order by `cargos`.`cargo`;

-- ----------------------------
-- View structure for view_departamentos
-- ----------------------------
DROP VIEW IF EXISTS `view_departamentos`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_departamentos` AS select `departamentos`.`id_departamento` AS `id_departamento`,`departamentos`.`departamento` AS `departamento`,`departamentos`.`descricao` AS `descricao`,`departamentos`.`status` AS `status`,`departamentos`.`criado` AS `criado`,`departamentos`.`alterado` AS `alterado`,`departamentos`.`excluido` AS `excluido` from `departamentos`;

-- ----------------------------
-- View structure for view_documento
-- ----------------------------
DROP VIEW IF EXISTS `view_documento`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_documento` AS select `documento`.`id_documento` AS `id_documento`,`documento`.`id_funcionario` AS `id_funcionario`,`documento`.`nome` AS `nome`,`documento`.`descricao` AS `descricao`,`documento`.`categoria` AS `categoria`,`documento`.`nivel` AS `nivel`,`documento`.`arquivo` AS `arquivo`,`documento`.`criado` AS `criado`,`documento`.`excluido` AS `excluido` from `documento`;

-- ----------------------------
-- View structure for view_funcionarios
-- ----------------------------
DROP VIEW IF EXISTS `view_funcionarios`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_funcionarios` AS select `funcionarios`.`id_funcionario` AS `id_funcionario`,`funcionarios`.`id_departamento` AS `id_departamento`,`departamentos`.`departamento` AS `departamento`,`funcionarios`.`id_cargo` AS `id_cargo`,`funcionarios`.`data_admissao` AS `data_admissao`,`funcionarios`.`data_demissao` AS `data_demissao`,`cargos`.`cargo` AS `cargo`,`funcionarios`.`funcionario` AS `funcionario`,`funcionarios`.`email` AS `email`,`funcionarios`.`telefone` AS `telefone`,`funcionarios`.`telefone_2` AS `telefone_2`,`funcionarios`.`tipo_contrato` AS `tipo_contrato`,`funcionarios`.`cpf` AS `cpf`,`funcionarios`.`cnpj` AS `cnpj`,`funcionarios`.`razao_social` AS `razao_social`,`funcionarios`.`cep` AS `cep`,`funcionarios`.`endereco` AS `endereco`,`funcionarios`.`bairro` AS `bairro`,`funcionarios`.`cidade` AS `cidade`,`funcionarios`.`cargo_365` AS `cargo_365`,`funcionarios`.`departamento_365` AS `departamento_365`,`funcionarios`.`uf` AS `uf`,`funcionarios`.`data_nascimento` AS `data_nascimento`,`funcionarios`.`foto` AS `foto`,`funcionarios`.`descricao` AS `descricao`,`funcionarios`.`status` AS `status`,`funcionarios`.`criado` AS `criado`,`funcionarios`.`alterado` AS `alterado`,`funcionarios`.`excluido` AS `excluido` from ((`funcionarios` left join `departamentos` on((`departamentos`.`id_departamento` = `funcionarios`.`id_departamento`))) left join `cargos` on((`cargos`.`id_cargo` = `funcionarios`.`id_cargo`)));

-- ----------------------------
-- View structure for view_layout
-- ----------------------------
DROP VIEW IF EXISTS `view_layout`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_layout` AS select `layout`.`id_layout` AS `id_layout`,`layout`.`icon` AS `icon`,`layout`.`modulo` AS `modulo`,`layout`.`rota` AS `rota` from `layout` order by `layout`.`id_layout`;

-- ----------------------------
-- View structure for view_logado
-- ----------------------------
DROP VIEW IF EXISTS `view_logado`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_logado` AS select `usuarios`.`email` AS `email`,`usuarios`.`role` AS `role`,`usuarios`.`logado` AS `logado`,`usuarios`.`name` AS `name` from `usuarios` where (`usuarios`.`logado` = 1) limit 20;

-- ----------------------------
-- View structure for view_noticias
-- ----------------------------
DROP VIEW IF EXISTS `view_noticias`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_noticias` AS select `noticias`.`id_noticias` AS `id_noticias`,`noticias`.`titulo` AS `titulo`,`noticias`.`resumo` AS `resumo`,`noticias`.`conteudo` AS `conteudo`,`noticias`.`categoria` AS `categoria`,`noticias`.`url_imagem` AS `url_imagem`,`noticias`.`url_fonte` AS `url_fonte`,`noticias`.`nome_fonte` AS `nome_fonte`,`noticias`.`ativo` AS `ativo`,`noticias`.`destaque` AS `destaque`,`noticias`.`criado` AS `criado` from `noticias`;

-- ----------------------------
-- View structure for view_select_usuarios
-- ----------------------------
DROP VIEW IF EXISTS `view_select_usuarios`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_select_usuarios` AS select `f`.`id_funcionario` AS `id_funcionario`,`f`.`funcionario` AS `funcionario`,`f`.`email` AS `email`,`f`.`status` AS `status`,`f`.`tipo_contrato` AS `tipo_contrato` from (`funcionarios` `f` left join `usuarios` `u` on((`f`.`id_funcionario` = `u`.`id_funcionario`))) where ((`u`.`id_funcionario` is null) and (`f`.`status` = 'Ativo') and (`f`.`funcionario` is not null) and (`f`.`funcionario` <> '') and (`f`.`email` is not null) and (`f`.`email` <> '')) order by `f`.`funcionario`;

-- ----------------------------
-- View structure for view_usuarios
-- ----------------------------
DROP VIEW IF EXISTS `view_usuarios`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `view_usuarios` AS select `usuarios`.`id` AS `id`,`usuarios`.`id_funcionario` AS `id_funcionario`,`usuarios`.`username` AS `username`,`usuarios`.`password` AS `password`,`usuarios`.`name` AS `name`,`usuarios`.`email` AS `email`,`usuarios`.`role` AS `role`,`usuarios`.`status` AS `status`,`usuarios`.`photo` AS `photo`,`usuarios`.`permissions` AS `permissions` from `usuarios`;

SET FOREIGN_KEY_CHECKS = 1;
