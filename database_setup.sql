SET FOREIGN_KEY_CHECKS=0;


DROP TABLE IF EXISTS `Tutores`;
CREATE TABLE `Tutores` (
  `tutor_id` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(100) NOT NULL,
  `telefone` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`tutor_id`)
);


INSERT INTO `Tutores` (`nome`, `telefone`) VALUES
('Mariana Oliveira', '(11) 98765-4321'),
('Rafael Souza', '(21) 91234-5678'),
('Juliana Pereira', '(31) 95555-8888');


DROP TABLE IF EXISTS `Caes`;
CREATE TABLE `Caes` (
  `cao_id` INT NOT NULL AUTO_INCREMENT,
  `tutor_id` INT NOT NULL,
  `nome_cao` VARCHAR(50) NOT NULL,
  `raca` VARCHAR(50) NOT NULL,
  `data_nascimento` DATE,
  PRIMARY KEY (`cao_id`),
  KEY `fk_tutor_id_idx` (`tutor_id`),
  CONSTRAINT `fk_tutor_id` FOREIGN KEY (`tutor_id`) REFERENCES `Tutores` (`tutor_id`)
);


INSERT INTO `Caes` (`tutor_id`, `nome_cao`, `raca`, `data_nascimento`) VALUES
(1, 'Thor', 'Golden Retriever', '2022-05-10'),
(2, 'Lola', 'Pug', '2023-01-15'),
(3, 'Max', 'Pastor Alemão', '2021-11-20'); 

SET FOREIGN_KEY_CHECKS=1;