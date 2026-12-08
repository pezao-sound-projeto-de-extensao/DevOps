DROP DATABASE IF EXISTS stockflow;

CREATE DATABASE stockflow
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE stockflow;

SET NAMES utf8mb4;
SET character_set_client = utf8mb4;
SET character_set_connection = utf8mb4;
SET character_set_results = utf8mb4;

CREATE TABLE cargos (
                        id INT NOT NULL AUTO_INCREMENT,
                        nome VARCHAR(255) NOT NULL,
                        descricao VARCHAR(255) DEFAULT NULL,
                        criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                        PRIMARY KEY (id)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

INSERT INTO cargos (
    id,
    nome,
    descricao,
    criado_em
) VALUES (
             1,
             'Administrador',
             'Cargo com acesso total ao sistema',
             '2026-04-14 00:51:33'
         );

CREATE TABLE permissoes (
                            id INT NOT NULL AUTO_INCREMENT,
                            nome VARCHAR(255) NOT NULL,
                            descricao VARCHAR(255) NOT NULL,
                            PRIMARY KEY (id)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

INSERT INTO permissoes (
    id,
    nome,
    descricao
) VALUES
      (1, 'GERENCIAR_USUARIOS', 'Permite gerenciar usuarios do sistema'),
      (2, 'GERENCIAR_CARGOS', 'Permite gerenciar cargos do sistema'),
      (3, 'CADASTRAR_ITENS', 'Permite cadastrar novos itens no estoque'),
      (4, 'EDITAR_ITENS', 'Permite editar itens do estoque'),
      (5, 'EXCLUIR_ITENS', 'Permite excluir ou inativar itens do estoque'),
      (6, 'REGISTRAR_ENTRADA', 'Permite registrar entradas de estoque'),
      (7, 'REGISTRAR_SAIDA', 'Permite registrar saidas de estoque'),
      (8, 'VER_RELATORIOS', 'Permite visualizar relatorios do sistema'),
      (9, 'GERENCIAR_ORCAMENTOS', 'Permite gerenciar clientes e orcamentos'),
      (10, 'GERENCIAR_ENCOMENDAS', 'Permite gerenciar encomendas');

CREATE TABLE cargo_permissoes (
                                  cargo_id INT NOT NULL,
                                  permissao_id INT NOT NULL,
                                  PRIMARY KEY (cargo_id, permissao_id),
                                  KEY fk_cargo_permissoes_permissao (permissao_id),
                                  CONSTRAINT fk_cargo_permissoes_cargo
                                      FOREIGN KEY (cargo_id)
                                          REFERENCES cargos (id),
                                  CONSTRAINT fk_cargo_permissoes_permissao
                                      FOREIGN KEY (permissao_id)
                                          REFERENCES permissoes (id)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

INSERT INTO cargo_permissoes (
    cargo_id,
    permissao_id
) VALUES
      (1, 1),
      (1, 2),
      (1, 3),
      (1, 4),
      (1, 5),
      (1, 6),
      (1, 7),
      (1, 8),
      (1, 9),
      (1, 10);

CREATE TABLE unidades (
                          id INT NOT NULL AUTO_INCREMENT,
                          nome VARCHAR(255) NOT NULL,
                          abreviacao VARCHAR(255) DEFAULT NULL,
                          PRIMARY KEY (id)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

INSERT INTO `unidades` (`id`, `nome`, `abreviacao`) VALUES (1,'Unidade','UN');
INSERT INTO `unidades` (`id`, `nome`, `abreviacao`) VALUES (2,'Par','PR');
INSERT INTO `unidades` (`id`, `nome`, `abreviacao`) VALUES (3,'Metro','M');
INSERT INTO `unidades` (`id`, `nome`, `abreviacao`) VALUES (10,'Rolo','RL');

CREATE TABLE categorias (
                            id INT NOT NULL AUTO_INCREMENT,
                            nome VARCHAR(255) NOT NULL,
                            criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                            PRIMARY KEY (id)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

INSERT INTO `categorias` (`id`, `nome`, `criado_em`) VALUES (1,'Som Automotivo','2026-06-08 00:17:33');
INSERT INTO `categorias` (`id`, `nome`, `criado_em`) VALUES (2,'Baterias','2026-06-08 00:17:33');
INSERT INTO `categorias` (`id`, `nome`, `criado_em`) VALUES (3,'Cabos e Conectores','2026-06-08 00:17:33');
INSERT INTO `categorias` (`id`, `nome`, `criado_em`) VALUES (4,'Iluminacao','2026-06-08 00:17:33');
INSERT INTO `categorias` (`id`, `nome`, `criado_em`) VALUES (5,'Materiais de capa','2026-06-08 00:17:33');
INSERT INTO `categorias` (`id`, `nome`, `criado_em`) VALUES (6,'Acessorios eletricos','2026-06-08 00:17:33');
INSERT INTO `categorias` (`id`, `nome`, `criado_em`) VALUES (7,'Outros','2026-06-08 00:17:33');
INSERT INTO `categorias` (`id`, `nome`, `criado_em`) VALUES (14,'Insulfilm','2026-12-08 13:12:36');
INSERT INTO `categorias` (`id`, `nome`, `criado_em`) VALUES (15,'Alarmes e Segurança','2026-12-08 13:12:36');

CREATE TABLE usuarios (
                          id INT NOT NULL AUTO_INCREMENT,
                          cargo_id INT NOT NULL,
                          nome VARCHAR(255) NOT NULL,
                          email VARCHAR(255) NOT NULL,
                          senha_hash VARCHAR(2000),
                          ativo TINYINT(1) NOT NULL DEFAULT '1',
                          ultimo_acesso DATETIME DEFAULT NULL,
                          criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                          PRIMARY KEY (id),
                          UNIQUE KEY uk_usuarios_email (email),
                          KEY fk_usuarios_cargo (cargo_id),
                          CONSTRAINT fk_usuarios_cargo
                              FOREIGN KEY (cargo_id)
                                  REFERENCES cargos (id)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

INSERT INTO usuarios (
    id,
    cargo_id,
    nome,
    email,
    senha_hash,
    ativo,
    ultimo_acesso,
    criado_em
) VALUES (
             1,
             1,
             'ADM',
             'adm@email.com',
             '$2a$10$FsYqdmjvhmmXTShZNqhGt.g8HHniASRM49aw5FP0GKKD1T0T4Rlkq',
             1,
             '2026-04-14 00:58:47',
             '2026-04-14 00:51:41'
         ), (2,1,'Cleiton Rodrigues','cleiton@email.com','$2a$10$m73IvNciHb/.qXoKA5ChA.aCQ62HXCPazzkB7ZGXkeybDQfTgiChW',1,NULL,'2026-09-14 23:35:03');

CREATE TABLE refresh_tokens (
                                id BIGINT NOT NULL AUTO_INCREMENT,
                                token_hash VARCHAR(100) NOT NULL,
                                expira_em TIMESTAMP NOT NULL,
                                revogado_em TIMESTAMP NULL,
                                usuario_id INT NOT NULL,
                                PRIMARY KEY (id),
                                KEY idx_refresh_token_usuario (usuario_id),
                                KEY idx_refresh_token_expira_em (expira_em),
                                CONSTRAINT fk_refresh_tokens_usuario
                                    FOREIGN KEY (usuario_id)
                                        REFERENCES usuarios(id)
                                        ON DELETE CASCADE
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

CREATE TABLE itens (
                       id INT NOT NULL AUTO_INCREMENT,
                       categoria_id INT NOT NULL,
                       unidade_id INT NOT NULL,
                       nome VARCHAR(255) NOT NULL,
                       quantidade_atual INT NOT NULL DEFAULT '0',
                       quantidade_minima INT NOT NULL DEFAULT '0',
                       preco_custo DOUBLE DEFAULT NULL,
                       preco_venda DOUBLE DEFAULT NULL,
                       ativo TINYINT(1) NOT NULL DEFAULT '1',
                       criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                       atualizado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
                           ON UPDATE CURRENT_TIMESTAMP,
                       PRIMARY KEY (id),
                       KEY fk_itens_categoria (categoria_id),
                       KEY fk_itens_unidade (unidade_id),
                       CONSTRAINT fk_itens_categoria
                           FOREIGN KEY (categoria_id)
                               REFERENCES categorias (id),
                       CONSTRAINT fk_itens_unidade
                           FOREIGN KEY (unidade_id)
                               REFERENCES unidades (id)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

CREATE TABLE movimentacoes (
                               id INT NOT NULL AUTO_INCREMENT,
                               item_id INT NOT NULL,
                               usuario_id INT NOT NULL,
                               tipo VARCHAR(20) NOT NULL,
                               quantidade INT NOT NULL,
                               estoque_antes INT NOT NULL,
                               estoque_depois INT NOT NULL,
                               data DATE NOT NULL,
                               observacao VARCHAR(255) DEFAULT NULL,
                               criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                               PRIMARY KEY (id),
                               KEY fk_movimentacoes_item (item_id),
                               KEY fk_movimentacoes_usuario (usuario_id),
                               CONSTRAINT fk_movimentacoes_item
                                   FOREIGN KEY (item_id)
                                       REFERENCES itens (id),
                               CONSTRAINT fk_movimentacoes_usuario
                                   FOREIGN KEY (usuario_id)
                                       REFERENCES usuarios (id),
                               CONSTRAINT chk_movimentacoes_tipo
                                   CHECK (tipo IN ('entrada', 'saida'))
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

CREATE TABLE arquivos (
                          id INT NOT NULL AUTO_INCREMENT,
                          item_id INT DEFAULT NULL,
                          movimentacao_id INT DEFAULT NULL,
                          tipo_arquivo VARCHAR(20) NOT NULL,
                          uri VARCHAR(500) DEFAULT NULL,
                          nome VARCHAR(255) DEFAULT NULL,
                          mime_type VARCHAR(100) DEFAULT NULL,
                          tamanho INT DEFAULT NULL,
                          criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                          PRIMARY KEY (id),
                          KEY idx_arquivos_item (item_id),
                          KEY idx_arquivos_movimentacao (movimentacao_id),
                          CONSTRAINT fk_arquivos_item
                              FOREIGN KEY (item_id)
                                  REFERENCES itens (id)
                                  ON DELETE CASCADE,
                          CONSTRAINT fk_arquivos_movimentacao
                              FOREIGN KEY (movimentacao_id)
                                  REFERENCES movimentacoes (id)
                                  ON DELETE CASCADE,
                          CONSTRAINT chk_arquivos_origem
                              CHECK (
                                  (
                                      item_id IS NOT NULL
                                          AND movimentacao_id IS NULL
                                      )
                                      OR
                                  (
                                      item_id IS NULL
                                          AND movimentacao_id IS NOT NULL
                                      )
                                  ),
                          CONSTRAINT chk_arquivos_tipo
                              CHECK (
                                  tipo_arquivo IN ('imagem', 'nota_entrada')
                                  )
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

CREATE TABLE alertas (
                         id INT NOT NULL AUTO_INCREMENT,
                         item_id INT NOT NULL,
                         tipo VARCHAR(30) NOT NULL,
                         visualizado TINYINT(1) NOT NULL DEFAULT '0',
                         criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                         PRIMARY KEY (id),
                         KEY fk_alertas_item (item_id),
                         CONSTRAINT fk_alertas_item
                             FOREIGN KEY (item_id)
                                 REFERENCES itens (id),
                         CONSTRAINT chk_alertas_tipo
                             CHECK (tipo IN ('estoque_baixo', 'zerado'))
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (1,1,1,'Rádio Bluetooth 1 DIN',2,3,185,299.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:37');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (2,1,1,'Central Multimídia 7 Polegadas',10,2,620,899.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:37');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (3,1,1,'Alto-falante Triaxial 6 Polegadas',17,6,78,129.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:37');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (4,1,1,'Subwoofer Automotivo 12 Polegadas',10,2,410,599.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:37');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (5,2,1,'Bateria Automotiva 60 Ah',3,3,425,579.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:37');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (6,2,1,'Bateria Automotiva 70 Ah',6,2,510,689.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:37');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (7,2,1,'Bateria de Moto 7 Ah',7,3,82,129.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:37');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (8,3,1,'Cabo RCA 5 Metros',53,8,18,34.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:37');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (9,3,1,'Cabo para Alto-falante 2 x 1,5 mm',88,15,4.5,9.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:37');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (10,3,1,'Cabo de Alimentação 10 mm',32,8,12,24.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:38');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (11,3,1,'Conector ISO para Rádio',61,5,14,29.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:38');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (12,4,1,'Lâmpada LED H4',24,6,38,69.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:38');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (13,4,1,'Lâmpada LED H7',25,5,42,74.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:38');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (14,4,1,'Kit Barra LED 12 V',19,3,55,99.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:38');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (15,5,1,'Capa de Banco Automotivo Universal',14,3,95,159.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:38');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (16,5,1,'Capa de Volante em Couro Sintético',58,5,22,44.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:38');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (17,5,1,'Capa para Alavanca de Câmbio',3,2,18,39.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:39');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (18,6,1,'Fusível Lâmina 10 A',95,15,1.2,3.5,1,'2026-11-05 23:04:54','2026-12-08 13:12:39');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (19,6,1,'Relé Automotivo 12 V',22,5,9,19.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:39');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (20,6,1,'Suporte de Fusíveis',30,3,16,32.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:39');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (21,7,2,'Kit Abraçadeiras Plásticas',27,8,6,14.9,1,'2026-11-05 23:04:54','2026-12-08 13:12:39');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (31,1,1,'Módulo Amplificador 4 Canais 400 W',4,2,320,499.9,1,'2026-08-12 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (32,1,1,'Módulo Amplificador Mono 1000 W',3,1,540,799.9,1,'2026-08-28 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (33,1,2,'Alto-falante Coaxial 5 Polegadas',31,4,62,109.9,1,'2026-07-09 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (34,1,2,'Alto-falante 6x9 Polegadas',4,3,115,189.9,1,'2026-11-13 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (35,1,2,'Kit Duas Vias 6 Polegadas',8,2,210,349.9,1,'2026-08-12 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (36,1,2,'Tweeter Automotivo 1 Polegada',33,4,35,69.9,1,'2026-08-13 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (37,1,1,'Subwoofer Automotivo 10 Polegadas',14,2,290,449.9,1,'2026-07-21 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (38,1,1,'Caixa Dutada para Subwoofer 12 Polegadas',0,1,180,299.9,1,'2026-07-11 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (39,1,1,'Driver de Corneta 300 W',3,2,145,239.9,1,'2026-07-20 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (40,1,1,'Rádio MP3 com USB e Bluetooth',10,3,98,169.9,1,'2026-07-02 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (41,1,1,'Antena Interna para Rádio',30,3,15,34.9,1,'2026-08-17 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (42,1,1,'Controle Remoto para Rádio Automotivo',35,3,12,29.9,1,'2026-09-04 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (43,1,1,'Capacitor Automotivo 1 Farad',1,1,160,259.9,1,'2026-10-01 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (44,2,1,'Bateria Automotiva 45 Ah',7,2,340,469.9,1,'2026-09-25 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (45,2,1,'Bateria Automotiva 90 Ah',2,1,640,849.9,1,'2026-10-26 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (46,2,1,'Bateria Estacionária 105 Ah',5,1,720,989.9,1,'2026-07-02 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (47,2,1,'Bateria de Moto 5 Ah',0,2,68,109.9,1,'2026-08-18 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (48,2,1,'Carregador de Bateria 10 A',3,1,170,269.9,1,'2026-09-02 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (49,2,2,'Polo de Bateria em Latão',3,5,9,19.9,1,'2026-08-15 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (50,2,1,'Cabo Auxiliar de Partida (Chupeta) 3 m',4,2,48,89.9,1,'2026-11-26 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (51,3,3,'Cabo de Força 21 mm',63,20,18,34.9,1,'2026-07-15 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (52,3,3,'Cabo Paralelo 2 x 2,5 mm',217,30,3.8,7.9,1,'2026-09-23 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (53,3,1,'Cabo RCA 1 Metro',10,6,8,17.9,1,'2026-07-06 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (54,3,1,'Kit de Instalação para Módulo 1000 W',0,2,75,139.9,1,'2026-10-26 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (55,3,1,'Terminal Olhal 10 mm',413,50,0.6,1.5,1,'2026-07-06 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (56,3,1,'Conector Engate Rápido Fêmea',144,50,0.3,0.9,1,'2026-08-03 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (57,3,1,'Chicote Plug & Play para Rádio',5,4,22,44.9,1,'2026-08-18 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (58,3,1,'Adaptador de Antena Fakra',13,4,9,22.9,1,'2026-06-22 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (59,4,2,'Lâmpada LED H11',8,4,44,79.9,1,'2026-10-29 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (60,4,2,'Lâmpada LED T10 Pingo',0,10,3,8.9,1,'2026-08-29 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (61,4,2,'Lâmpada Halógena H4 Super Branca',12,5,22,44.9,1,'2026-09-28 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (62,4,1,'Kit Xenon 6000 K',4,2,120,219.9,1,'2026-07-29 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (63,4,2,'Farol de Milha Redondo',6,2,85,149.9,1,'2026-10-12 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (64,4,1,'Fita LED 12 V 5 Metros',4,3,25,54.9,1,'2026-07-18 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (65,4,1,'Strobo LED 4 Pontos',5,2,65,119.9,1,'2026-07-31 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (66,5,1,'Capa de Banco em Couro Sintético Preta',16,2,240,399.9,1,'2026-07-27 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (67,5,1,'Tapete Automotivo de Borracha',11,3,45,89.9,1,'2026-08-03 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (68,5,1,'Capa para Cobrir Carro Tamanho M',2,2,70,129.9,1,'2026-08-08 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (69,5,3,'Tecido Carpete Automotivo',6,10,14,29.9,1,'2026-09-08 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (70,5,1,'Cola de Contato 750 ml',10,4,28,49.9,1,'2026-10-01 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (71,5,3,'Manta Acústica Autoadesiva',30,8,32,59.9,1,'2026-10-17 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (72,6,1,'Fusível Mini Lâmina 15 A',249,20,1,3,1,'2026-10-06 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (73,6,1,'Fusível ANL 100 A',17,4,9,19.9,1,'2026-07-27 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (74,6,1,'Porta-fusível ANL',13,3,18,36.9,1,'2026-07-02 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (75,6,1,'Chave Geral de Bateria',3,2,38,69.9,1,'2026-11-24 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (76,6,1,'Interruptor Liga/Desliga 12 V',11,8,5,12.9,1,'2026-08-28 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (77,6,1,'Multímetro Digital',2,1,55,99.9,1,'2026-07-27 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (78,7,1,'Fita Isolante 20 m',45,15,4,9.9,1,'2026-09-05 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (79,7,1,'Espaguete Termo-retrátil Sortido',21,6,12,24.9,1,'2026-08-15 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (80,7,1,'Parafuso Autoatarraxante (pacote 100)',10,5,9,19.9,1,'2026-09-12 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (81,14,10,'Insulfilm G5 Preto Rolo 0,75 x 30 m',12,2,180,319.9,1,'2026-08-14 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (82,14,10,'Insulfilm G20 Fumê Rolo 0,75 x 30 m',2,2,170,299.9,1,'2026-07-03 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (83,14,10,'Insulfilm G35 Fumê Rolo 0,75 x 30 m',7,2,170,299.9,1,'2026-08-08 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (84,14,10,'Insulfilm G50 Grafite Rolo 0,75 x 30 m',3,1,165,289.9,1,'2026-09-15 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (85,14,10,'Insulfilm G70 Transparente Antivandalismo Rolo 0,75 x 30 m',3,1,210,369.9,1,'2026-08-15 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (86,14,10,'Insulfilm Azul G20 Rolo 0,50 x 30 m',2,1,150,259.9,1,'2026-06-22 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (87,14,10,'Insulfilm Espelhado Prata G15 Rolo 0,75 x 30 m',2,1,220,389.9,1,'2026-09-28 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (88,14,10,'Insulfilm Nano Cerâmica G35 Rolo 0,75 x 30 m',5,1,380,649.9,1,'2026-10-01 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (89,15,1,'Alarme Automotivo com 2 Controles',10,3,120,219.9,1,'2026-08-22 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (90,15,1,'Alarme com Bloqueio e Sensor de Presença',2,2,160,289.9,1,'2026-11-13 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (91,15,1,'Alarme de Moto com Sirene',6,2,95,179.9,1,'2026-07-31 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (92,15,1,'Sensor Ultrassônico para Alarme',9,3,28,59.9,1,'2026-07-13 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (93,15,1,'Sirene para Alarme 12 V',27,4,25,49.9,1,'2026-07-24 09:00:00','2026-12-08 16:12:46');
INSERT INTO `itens` (`id`, `categoria_id`, `unidade_id`, `nome`, `quantidade_atual`, `quantidade_minima`, `preco_custo`, `preco_venda`, `ativo`, `criado_em`, `atualizado_em`) VALUES (94,15,1,'Controle Remoto Extra para Alarme',19,4,18,39.9,1,'2026-08-24 09:00:00','2026-12-08 16:12:46');

INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (1,1,NULL,'imagem','ff5869a1-5e3c-4b68-8d76-f61ebe3ffc36','radio-bluetooth',NULL,NULL,'2026-09-14 11:36:22');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (2,2,NULL,'imagem','6243abed-4b81-4c9c-8db0-7bb65754c717','central-multimidia',NULL,NULL,'2026-09-14 11:54:02');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (3,3,NULL,'imagem','e8ac6575-edf4-43df-9982-db8b5020314a','auto-falante',NULL,NULL,'2026-09-14 11:54:40');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (4,4,NULL,'imagem','7f0b2972-a575-4890-b683-cd419b61fec5','subwoofer',NULL,NULL,'2026-09-14 11:55:02');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (5,5,NULL,'imagem','bb742b1c-e914-4775-9741-9f433328bd71','bateria-60',NULL,NULL,'2026-09-14 11:55:23');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (6,6,NULL,'imagem','b7b45478-fb9b-478a-b3fe-6831125839aa','bateria-70',NULL,NULL,'2026-09-14 11:56:07');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (7,7,NULL,'imagem','d9b67453-af02-4c5e-b810-33cead3fe2a4','bateria-moto',NULL,NULL,'2026-09-14 11:56:25');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (8,8,NULL,'imagem','3c390143-164c-402d-9a55-1095884f74c1','cabo-rca',NULL,NULL,'2026-09-14 11:58:29');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (9,9,NULL,'imagem','56deffc9-3f19-40e7-bd56-0fda55b7bc53','cabo-1-5-mm',NULL,NULL,'2026-09-14 11:58:54');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (10,10,NULL,'imagem','7add90f5-f631-4979-b405-ec4db9b1c0f8','csbo-10-mm',NULL,NULL,'2026-09-14 11:59:12');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (11,11,NULL,'imagem','a787fa7e-550b-4497-a2d5-6894fb153d31','conector-iso',NULL,NULL,'2026-09-14 11:59:37');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (12,12,NULL,'imagem','c3df10a7-6ec4-4c8e-b755-db92bcdbbcc3','lampada-h4',NULL,NULL,'2026-09-14 12:00:03');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (13,13,NULL,'imagem','8c23a32f-aba7-4c00-93ea-3aba07e78eec','lampada-h7',NULL,NULL,'2026-09-14 12:00:20');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (14,14,NULL,'imagem','0ddfc1b9-4859-4187-ba06-410a6fad5541','barra-led',NULL,NULL,'2026-09-14 12:00:47');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (15,15,NULL,'imagem','e6f9b374-0423-43a6-8651-af36d254def6','capa-banco',NULL,NULL,'2026-09-14 12:01:23');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (16,16,NULL,'imagem','541316b2-9aab-448a-830f-089223a94a82','capa-volante',NULL,NULL,'2026-09-14 12:01:41');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (17,17,NULL,'imagem','745b5f13-627f-492c-be82-52c16ae774da','capa-cambio',NULL,NULL,'2026-09-14 12:01:59');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (18,18,NULL,'imagem','192b560b-a1ab-4691-a2ad-5bfb17df097b','fusivel',NULL,NULL,'2026-09-14 12:03:47');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (19,19,NULL,'imagem','f6b95772-f96c-4479-bc1f-8310f6fc6613','rele',NULL,NULL,'2026-09-14 12:04:06');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (20,20,NULL,'imagem','4dfd04f6-2790-40c5-9b17-b97d4a3b9a6c','suporte-fusivel',NULL,NULL,'2026-09-14 12:04:22');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (21,21,NULL,'imagem','10723b61-fbda-4df4-87c9-3ffaa3a449b8','abracadeira',NULL,NULL,'2026-09-14 12:04:38');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (28,31,NULL,'imagem','67bda2db-2a46-44cd-ade0-9691ef2384e6','31',NULL,NULL,'2026-12-08 13:12:39');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (29,32,NULL,'imagem','c8937ba0-0332-4e42-b4c4-45990fc823f1','32',NULL,NULL,'2026-12-08 13:12:40');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (30,33,NULL,'imagem','992e159f-9684-4331-b23e-1ad47d521863','33',NULL,NULL,'2026-12-08 13:12:40');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (31,34,NULL,'imagem','2be348eb-106a-46f0-898a-058a646bc276','34',NULL,NULL,'2026-12-08 13:12:40');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (32,35,NULL,'imagem','9953996c-d23f-41b6-a673-deaefbf3f157','35',NULL,NULL,'2026-12-08 13:12:40');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (33,36,NULL,'imagem','93412f98-09c1-4357-8beb-cb0a24f42e8d','36',NULL,NULL,'2026-12-08 13:12:40');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (34,37,NULL,'imagem','35932872-9d7d-42dd-9f06-e97dbfadd27f','37',NULL,NULL,'2026-12-08 13:12:40');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (35,38,NULL,'imagem','e9b223b8-a224-4e79-aecc-78b6c3c418c3','38',NULL,NULL,'2026-12-08 13:12:41');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (36,39,NULL,'imagem','4ea3faa4-d11e-43ae-a761-d5a063cd934c','39',NULL,NULL,'2026-12-08 13:12:41');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (37,40,NULL,'imagem','2a2fd29a-71cb-41ca-b1de-fd93a012c67e','40',NULL,NULL,'2026-12-08 13:12:41');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (38,41,NULL,'imagem','e16ead25-2b6c-4a52-8457-9453a462ae7b','41',NULL,NULL,'2026-12-08 13:12:41');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (39,42,NULL,'imagem','5cab8a1b-c276-4724-9ac0-26dd505fbe0f','42',NULL,NULL,'2026-12-08 13:12:41');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (40,43,NULL,'imagem','82769fe6-14cb-4e57-8126-d55f878c12ec','43',NULL,NULL,'2026-12-08 13:12:41');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (41,44,NULL,'imagem','c207eb1b-a731-4b2d-96b9-8bc25b42c3e5','44',NULL,NULL,'2026-12-08 13:12:41');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (42,45,NULL,'imagem','adde2308-5289-433a-b644-46b36d464150','45',NULL,NULL,'2026-12-08 13:12:41');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (43,46,NULL,'imagem','9eb0bfe8-ab6c-44f2-aa63-f994cd0c8a04','46',NULL,NULL,'2026-12-08 13:12:41');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (44,47,NULL,'imagem','c53971af-c3c9-465c-a90b-5f41028c21c0','47',NULL,NULL,'2026-12-08 13:12:42');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (45,48,NULL,'imagem','32acae6d-7705-4843-bb5e-15f57f13c2a3','48',NULL,NULL,'2026-12-08 13:12:42');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (46,49,NULL,'imagem','e7131432-790f-4c01-bb0a-7b22d81f8ac8','49',NULL,NULL,'2026-12-08 13:12:42');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (47,50,NULL,'imagem','52ae6717-f3e2-4757-acd8-9fb04eae237f','50',NULL,NULL,'2026-12-08 13:12:42');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (48,51,NULL,'imagem','94c5d798-0bc9-4769-9949-6b699548e2c5','51',NULL,NULL,'2026-12-08 13:12:42');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (49,52,NULL,'imagem','84f25b39-d036-4c5e-8e23-adb09d7377b7','52',NULL,NULL,'2026-12-08 13:12:42');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (50,53,NULL,'imagem','4694ef80-ef3e-4a51-bde3-4bce2afb94fa','53',NULL,NULL,'2026-12-08 13:12:42');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (51,55,NULL,'imagem','26bfb0aa-9276-4f73-9dd0-f5be80947d44','55',NULL,NULL,'2026-12-08 13:12:43');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (52,56,NULL,'imagem','794ce4f2-4860-4cf5-8a6a-fde3e8a0d85a','56',NULL,NULL,'2026-12-08 13:12:43');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (53,57,NULL,'imagem','e6adde8f-4736-4e80-9e7b-b2c04057e931','57',NULL,NULL,'2026-12-08 13:12:43');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (54,58,NULL,'imagem','39200028-7489-4a8d-aea9-f8cacd118010','58',NULL,NULL,'2026-12-08 13:12:43');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (55,59,NULL,'imagem','67d259a3-cc21-4417-974a-103f09d8fbec','59',NULL,NULL,'2026-12-08 13:12:43');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (56,60,NULL,'imagem','05f43ed7-609e-4af7-b0aa-62f422be7f92','60',NULL,NULL,'2026-12-08 13:12:43');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (57,61,NULL,'imagem','1a7efc86-c5f3-45ea-856f-1a998d87bb9d','61',NULL,NULL,'2026-12-08 13:12:44');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (58,62,NULL,'imagem','9df5cd60-49f9-4bbb-8abc-f752c3ea5c1a','62',NULL,NULL,'2026-12-08 13:12:44');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (59,63,NULL,'imagem','d34a5b49-449e-427a-ba11-d8be0bd42dc6','63',NULL,NULL,'2026-12-08 13:12:44');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (60,64,NULL,'imagem','379f940c-5af6-4a7b-8c3c-b6e76be89ecc','64',NULL,NULL,'2026-12-08 13:12:44');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (61,65,NULL,'imagem','695eb6a2-18e0-445e-817a-779fcb33c03e','65',NULL,NULL,'2026-12-08 13:12:44');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (62,66,NULL,'imagem','04163b37-036f-4252-8002-a9eccf0b3c68','66',NULL,NULL,'2026-12-08 13:12:44');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (63,67,NULL,'imagem','9862e2c8-d571-48b2-ab62-ba2bd2453305','67',NULL,NULL,'2026-12-08 13:12:44');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (64,68,NULL,'imagem','d822007e-f783-4fc2-ba6e-e84c4f2bb3f6','68',NULL,NULL,'2026-12-08 13:12:44');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (65,69,NULL,'imagem','1afd0dc4-e569-4ff2-990a-d95dac29333f','69',NULL,NULL,'2026-12-08 13:12:44');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (66,70,NULL,'imagem','54973d1a-b870-43a8-b343-940f3db4b4d6','70',NULL,NULL,'2026-12-08 13:12:44');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (67,71,NULL,'imagem','ae58e066-238b-47c4-b876-cfa81e3662fb','71',NULL,NULL,'2026-12-08 13:12:44');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (68,72,NULL,'imagem','f0917fd3-98dd-4dfb-944a-91b43a6c08a8','72',NULL,NULL,'2026-12-08 13:12:45');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (69,73,NULL,'imagem','fb6ae9b1-1b48-4379-abc4-9a7214832007','73',NULL,NULL,'2026-12-08 13:12:45');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (70,74,NULL,'imagem','a7a72278-0d2d-4df2-b0d0-f30fd4932e65','74',NULL,NULL,'2026-12-08 13:12:45');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (71,75,NULL,'imagem','1c74f0ca-fed1-47bd-b65c-e036674520e1','75',NULL,NULL,'2026-12-08 13:12:45');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (72,76,NULL,'imagem','1eb5d2df-9d3f-4f63-bf3c-87d68bfd06af','76',NULL,NULL,'2026-12-08 13:12:45');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (73,77,NULL,'imagem','9b6561ba-6c5c-4d86-a0d9-202a8087f087','77',NULL,NULL,'2026-12-08 13:12:45');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (74,78,NULL,'imagem','147a99dc-be17-446a-8b00-90b846d2d9c6','78',NULL,NULL,'2026-12-08 13:12:45');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (75,79,NULL,'imagem','e3f0452b-d683-48c6-972a-f06c39bbe510','79',NULL,NULL,'2026-12-08 13:12:45');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (76,80,NULL,'imagem','1889a61e-8fc2-4d7f-b57f-5c229f37b0be','80',NULL,NULL,'2026-12-08 13:12:46');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (77,54,NULL,'imagem','06b5aaba-6edd-4250-b7cf-617d0e42bc1b','54',NULL,NULL,'2026-12-08 13:20:04');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (78,81,NULL,'imagem','48999e26-cfe7-4860-9542-b7077187b301','81',NULL,NULL,'2026-12-08 13:20:04');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (79,82,NULL,'imagem','dc975f70-d493-4204-97eb-640f8a26d4e1','82',NULL,NULL,'2026-12-08 13:20:04');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (80,83,NULL,'imagem','de34a337-dade-4363-a42c-743c8b51d151','83',NULL,NULL,'2026-12-08 13:20:04');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (81,84,NULL,'imagem','03bfe267-382a-4b48-bbc0-e97048e20a4c','84',NULL,NULL,'2026-12-08 13:20:04');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (82,85,NULL,'imagem','3f86fd0c-4130-49a2-b037-b07a8e1e9bca','85',NULL,NULL,'2026-12-08 13:20:04');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (83,86,NULL,'imagem','f321051c-23db-4882-a1cb-8b953dd66222','86',NULL,NULL,'2026-12-08 13:20:04');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (84,87,NULL,'imagem','49659aa7-a7f0-467e-94fb-5ce788062358','87',NULL,NULL,'2026-12-08 13:20:04');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (85,88,NULL,'imagem','4e0ad2f9-c69d-413d-9576-65ac368aecb5','88',NULL,NULL,'2026-12-08 13:20:04');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (86,89,NULL,'imagem','6c35a22e-6487-41e0-89a6-6337b8ddc0bc','89',NULL,NULL,'2026-12-08 13:20:04');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (87,91,NULL,'imagem','06d4c2ec-ee9b-4651-adfb-8ced894a6486','91',NULL,NULL,'2026-12-08 13:20:04');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (88,92,NULL,'imagem','b314a580-7ed6-4eb7-a335-0fe51ae7db20','92',NULL,NULL,'2026-12-08 13:20:04');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (89,93,NULL,'imagem','d6e4b94c-4c39-4715-93ed-8d9e7719675a','93',NULL,NULL,'2026-12-08 13:20:04');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (90,94,NULL,'imagem','219c3ccc-c6b1-4555-9135-25cf6123a908','94',NULL,NULL,'2026-12-08 13:20:04');
INSERT INTO `arquivos` (`id`, `item_id`, `movimentacao_id`, `tipo_arquivo`, `uri`, `nome`, `mime_type`, `tamanho`, `criado_em`) VALUES (91,90,NULL,'imagem','1068a901-a52a-4bf4-832c-930fc5b57f4b','90',NULL,NULL,'2026-12-08 13:52:37');

INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (1,1,1,'entrada',10,0,10,'2026-08-14','Compra inicial de rádios Bluetooth','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (2,1,1,'saida',2,10,8,'2026-08-15','Venda para cliente','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (3,2,1,'entrada',6,0,6,'2026-08-14','Compra inicial de centrais multimídia','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (4,2,1,'saida',1,6,5,'2026-08-16','Venda para cliente','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (5,3,1,'entrada',16,0,16,'2026-08-15','Reposição de alto-falantes','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (6,3,1,'saida',2,16,14,'2026-08-17','Venda de alto-falantes','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (7,4,1,'entrada',4,0,4,'2026-08-16','Compra de subwoofers','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (8,4,1,'saida',1,4,3,'2026-08-18','Venda de subwoofer','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (9,5,1,'entrada',8,0,8,'2026-08-17','Compra de baterias automotivas','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (10,5,1,'saida',1,8,7,'2026-08-19','Venda de bateria','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (11,6,1,'entrada',5,0,5,'2026-08-18','Compra de baterias 70 Ah','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (12,6,1,'saida',1,5,4,'2026-08-20','Venda de bateria','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (13,7,1,'entrada',3,0,3,'2026-08-19','Compra de baterias de moto','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (14,7,1,'saida',1,3,2,'2026-08-21','Venda de bateria de moto','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (15,8,1,'entrada',20,0,20,'2026-08-20','Compra de cabos RCA','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (16,8,1,'saida',2,20,18,'2026-08-22','Venda de cabos RCA','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (17,9,1,'entrada',50,0,50,'2026-08-21','Compra de cabo para alto-falante','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (18,9,1,'saida',5,50,45,'2026-08-23','Venda de cabo por metro','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (19,10,1,'entrada',25,0,25,'2026-08-22','Compra de cabos de alimentação','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (20,10,1,'saida',3,25,22,'2026-08-24','Venda de cabos','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (21,11,1,'entrada',12,0,12,'2026-08-23','Compra de conectores ISO','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (22,11,1,'saida',1,12,11,'2026-08-25','Venda de conector ISO','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (23,12,1,'entrada',18,0,18,'2026-08-24','Compra de lâmpadas H4','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (24,12,1,'saida',2,18,16,'2026-08-26','Venda de lâmpadas','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (25,13,1,'entrada',5,0,5,'2026-08-25','Compra de lâmpadas H7','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (26,13,1,'saida',1,5,4,'2026-08-27','Venda de lâmpada','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (27,14,1,'entrada',10,0,10,'2026-08-26','Compra de barras LED','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (28,14,1,'saida',1,10,9,'2026-08-28','Venda de barra LED','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (29,15,1,'entrada',7,0,7,'2026-08-27','Compra de capas de banco','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (30,15,1,'saida',1,7,6,'2026-08-29','Venda de capa de banco','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (31,16,1,'entrada',15,0,15,'2026-08-28','Compra de capas de volante','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (32,16,1,'saida',2,15,13,'2026-08-30','Venda de capas de volante','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (33,17,1,'entrada',2,0,2,'2026-08-29','Compra de capas de câmbio','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (34,17,1,'saida',1,2,1,'2026-08-31','Venda de capa de câmbio','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (35,18,1,'entrada',40,0,40,'2026-08-30','Compra de fusíveis','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (36,18,1,'saida',2,40,38,'2026-09-01','Venda de fusíveis','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (37,19,1,'entrada',14,0,14,'2026-08-31','Compra de relés','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (38,19,1,'saida',2,14,12,'2026-09-02','Venda de relés','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (39,20,1,'entrada',4,0,4,'2026-09-01','Compra de suportes de fusíveis','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (40,20,1,'saida',1,4,3,'2026-09-03','Venda de suporte','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (41,21,1,'entrada',24,0,24,'2026-09-02','Compra de kits de abraçadeiras','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (42,21,1,'saida',4,24,20,'2026-09-14','Venda de kits','2026-11-05 23:04:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (76,1,1,'saida',1,8,7,'2026-09-16',NULL,'2026-09-16 09:33:34');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (77,1,2,'saida',1,7,6,'2026-10-12','Uso interno na instalação','2026-10-12 14:14:17');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (78,1,2,'saida',2,6,4,'2026-11-06','Venda para oficina parceira','2026-11-06 14:30:43');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (79,1,1,'saida',2,4,2,'2026-12-07','Uso interno na instalação','2026-12-07 11:50:44');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (80,2,1,'saida',1,5,4,'2026-09-04','Venda para cliente','2026-09-04 17:41:31');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (81,2,1,'entrada',6,4,10,'2026-09-28','Compra LuzCar Importadora, NF 98612','2026-09-28 14:55:24');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (82,3,1,'saida',5,14,9,'2026-08-24','Instalação em veículo de cliente','2026-08-24 13:32:27');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (83,3,2,'saida',4,9,5,'2026-08-29','Venda pelo WhatsApp','2026-08-29 14:56:02');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (84,3,1,'saida',5,5,0,'2026-10-06','Venda para oficina parceira','2026-10-06 16:02:52');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (85,3,1,'entrada',17,0,17,'2026-10-20','Compra Mega Som Distribuidora, NF 66062','2026-10-20 17:26:13');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (86,4,1,'entrada',8,3,11,'2026-08-28','Compra Mega Som Distribuidora, NF 82205','2026-08-28 11:02:28');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (87,4,2,'saida',1,11,10,'2026-12-07','Venda balcão','2026-12-07 14:53:43');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (88,5,2,'saida',2,7,5,'2026-09-10',NULL,'2026-09-10 08:46:43');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (89,5,1,'saida',2,5,3,'2026-11-16','Venda para oficina parceira','2026-11-16 08:18:52');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (90,6,1,'entrada',4,4,8,'2026-08-21','Compra Mega Som Distribuidora, NF 30141','2026-08-21 17:14:13');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (91,6,2,'saida',1,8,7,'2026-09-17','Instalação em veículo de cliente','2026-09-17 13:14:29');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (92,6,2,'saida',1,7,6,'2026-12-01',NULL,'2026-12-01 16:29:47');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (93,7,1,'entrada',8,2,10,'2026-08-25','Compra Eletro Peças Brasil, NF 80708','2026-08-25 14:45:27');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (94,7,2,'saida',1,10,9,'2026-10-17','Venda pelo WhatsApp','2026-10-17 16:17:53');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (95,7,2,'saida',2,9,7,'2026-10-28','Venda balcão','2026-10-28 09:13:08');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (96,8,1,'saida',4,18,14,'2026-09-01','Uso interno na instalação','2026-09-01 17:41:58');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (97,8,1,'saida',8,14,6,'2026-09-02',NULL,'2026-09-02 15:11:16');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (98,8,1,'entrada',16,6,22,'2026-09-30','Compra Eletro Peças Brasil, NF 68171','2026-09-30 14:50:24');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (99,8,2,'entrada',20,22,42,'2026-10-06','Compra Distribuidora Paulista, NF 83390','2026-10-06 10:38:14');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (100,8,2,'entrada',16,42,58,'2026-10-31',NULL,'2026-10-31 10:39:57');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (101,8,1,'saida',2,58,56,'2026-12-07','Instalação em veículo de cliente','2026-12-07 13:25:06');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (102,8,1,'saida',3,56,53,'2026-12-08','Instalação em veículo de cliente','2026-12-08 17:05:40');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (103,9,2,'saida',15,45,30,'2026-09-12','Venda balcão','2026-09-12 17:13:00');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (104,9,2,'saida',1,30,29,'2026-09-26','Uso interno na instalação','2026-09-26 16:48:02');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (105,9,2,'saida',2,29,27,'2026-10-05',NULL,'2026-10-05 14:21:10');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (106,9,1,'entrada',40,27,67,'2026-10-06','Compra AutoSom Atacado, NF 54893','2026-10-06 13:21:45');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (107,9,2,'entrada',32,67,99,'2026-10-26',NULL,'2026-10-26 15:45:14');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (108,9,2,'saida',11,99,88,'2026-11-23','Venda balcão','2026-11-23 10:40:56');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (109,10,2,'saida',3,22,19,'2026-10-03','Uso interno na instalação','2026-10-03 08:09:00');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (110,10,2,'saida',6,19,13,'2026-10-05','Venda pelo WhatsApp','2026-10-05 10:42:10');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (111,10,1,'saida',2,13,11,'2026-10-20','Instalação em veículo de cliente','2026-10-20 11:03:51');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (112,10,1,'saida',3,11,8,'2026-10-23','Uso interno na instalação','2026-10-23 15:12:45');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (113,10,1,'saida',6,8,2,'2026-10-28','Venda para oficina parceira','2026-10-28 14:52:12');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (114,10,1,'entrada',19,2,21,'2026-11-02',NULL,'2026-11-02 10:42:45');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (115,10,1,'saida',3,21,18,'2026-11-05','Venda pelo WhatsApp','2026-11-05 10:57:11');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (116,10,2,'saida',6,18,12,'2026-11-11','Instalação em veículo de cliente','2026-11-11 14:37:42');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (117,10,2,'saida',1,12,11,'2026-11-11','Venda balcão','2026-11-11 12:16:56');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (118,10,2,'saida',2,11,9,'2026-11-12','Venda pelo WhatsApp','2026-11-12 09:31:36');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (119,10,2,'entrada',25,9,34,'2026-12-03','Compra Mega Som Distribuidora, NF 87639','2026-12-03 12:47:14');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (120,10,2,'saida',2,34,32,'2026-12-03','Venda para cliente','2026-12-03 17:21:19');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (121,11,1,'saida',4,11,7,'2026-09-17','Venda para oficina parceira','2026-09-17 10:24:55');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (122,11,1,'entrada',14,7,21,'2026-09-23','Compra LuzCar Importadora, NF 43810','2026-09-23 12:00:40');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (123,11,1,'saida',5,21,16,'2026-10-26',NULL,'2026-10-26 10:48:33');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (124,11,2,'entrada',12,16,28,'2026-11-13',NULL,'2026-11-13 10:00:45');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (125,11,2,'saida',4,28,24,'2026-11-17',NULL,'2026-11-17 09:38:06');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (126,11,1,'saida',3,24,21,'2026-11-18','Instalação em veículo de cliente','2026-11-18 10:08:19');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (127,11,2,'entrada',13,21,34,'2026-11-20','Compra Eletro Peças Brasil, NF 53978','2026-11-20 13:47:14');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (128,11,1,'entrada',13,34,47,'2026-11-30','Compra Mega Som Distribuidora, NF 83650','2026-11-30 10:31:14');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (129,11,1,'entrada',14,47,61,'2026-12-04',NULL,'2026-12-04 13:14:31');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (130,12,2,'entrada',18,16,34,'2026-09-24','Compra AutoSom Atacado, NF 10054','2026-09-24 10:43:40');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (131,12,2,'saida',1,34,33,'2026-09-29','Instalação em veículo de cliente','2026-09-29 12:33:03');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (132,12,1,'saida',5,33,28,'2026-10-27','Uso interno na instalação','2026-10-27 12:34:18');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (133,12,2,'saida',2,28,26,'2026-11-16','Instalação em veículo de cliente','2026-11-16 17:12:22');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (134,12,1,'saida',2,26,24,'2026-12-01','Venda balcão','2026-12-01 10:18:57');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (135,13,2,'entrada',17,4,21,'2026-09-04','Compra AutoSom Atacado, NF 86875','2026-09-04 11:57:37');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (136,13,2,'saida',2,21,19,'2026-09-07','Venda para cliente','2026-09-07 10:51:15');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (137,13,1,'saida',1,19,18,'2026-09-12','Instalação em veículo de cliente','2026-09-12 10:23:26');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (138,13,1,'saida',2,18,16,'2026-10-01','Venda para oficina parceira','2026-10-01 11:23:25');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (139,13,2,'entrada',12,16,28,'2026-10-07','Compra AutoSom Atacado, NF 34563','2026-10-07 17:46:46');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (140,13,2,'saida',3,28,25,'2026-11-18',NULL,'2026-11-18 16:43:38');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (141,14,1,'saida',1,9,8,'2026-09-05','Uso interno na instalação','2026-09-05 12:17:53');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (142,14,2,'entrada',5,8,13,'2026-09-19','Compra Distribuidora Paulista, NF 80867','2026-09-19 13:18:31');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (143,14,2,'entrada',8,13,21,'2026-10-10','Compra LuzCar Importadora, NF 70761','2026-10-10 11:38:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (144,14,1,'saida',2,21,19,'2026-10-17',NULL,'2026-10-17 10:19:00');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (145,15,2,'saida',1,6,5,'2026-09-21',NULL,'2026-09-21 12:50:14');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (146,15,1,'saida',1,5,4,'2026-10-12','Uso interno na instalação','2026-10-12 15:51:11');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (147,15,2,'entrada',10,4,14,'2026-11-05','Compra Distribuidora Paulista, NF 83830','2026-11-05 12:45:17');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (148,16,1,'entrada',14,13,27,'2026-09-28','Compra Mega Som Distribuidora, NF 82927','2026-09-28 08:12:52');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (149,16,1,'entrada',14,27,41,'2026-10-02',NULL,'2026-10-02 14:48:28');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (150,16,2,'entrada',17,41,58,'2026-11-13',NULL,'2026-11-13 11:23:46');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (151,17,1,'entrada',7,1,8,'2026-09-05','Compra Distribuidora Paulista, NF 27325','2026-09-05 14:33:26');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (152,17,2,'saida',1,8,7,'2026-09-11','Instalação em veículo de cliente','2026-09-11 10:35:50');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (153,17,1,'saida',1,7,6,'2026-09-23','Venda balcão','2026-09-23 11:18:56');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (154,17,1,'saida',1,6,5,'2026-10-12','Uso interno na instalação','2026-10-12 16:47:11');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (155,17,2,'saida',1,5,4,'2026-10-16','Venda balcão','2026-10-16 11:59:05');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (156,17,1,'saida',3,4,1,'2026-10-31','Instalação em veículo de cliente','2026-10-31 11:33:53');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (157,17,1,'entrada',6,1,7,'2026-11-07','Compra Eletro Peças Brasil, NF 51916','2026-11-07 13:52:11');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (158,17,2,'saida',2,7,5,'2026-11-17','Venda balcão','2026-11-17 16:39:17');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (159,17,2,'saida',2,5,3,'2026-12-01','Venda para cliente','2026-12-01 13:39:52');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (160,18,1,'saida',6,38,32,'2026-09-28','Instalação em veículo de cliente','2026-09-28 14:00:37');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (161,18,1,'saida',8,32,24,'2026-10-08',NULL,'2026-10-08 09:35:52');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (162,18,2,'entrada',31,24,55,'2026-10-10',NULL,'2026-10-10 17:57:31');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (163,18,2,'entrada',35,55,90,'2026-11-06','Compra Eletro Peças Brasil, NF 67993','2026-11-06 12:59:57');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (164,18,1,'saida',7,90,83,'2026-11-06','Uso interno na instalação','2026-11-06 13:07:15');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (165,18,2,'saida',11,83,72,'2026-11-12','Instalação em veículo de cliente','2026-11-12 08:36:23');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (166,18,1,'saida',6,72,66,'2026-11-30','Venda para cliente','2026-11-30 15:40:13');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (167,18,2,'entrada',44,66,110,'2026-12-01','Compra AutoSom Atacado, NF 34239','2026-12-01 14:31:53');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (168,18,1,'saida',15,110,95,'2026-12-07',NULL,'2026-12-07 17:38:49');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (169,19,2,'saida',3,12,9,'2026-09-04','Uso interno na instalação','2026-09-04 16:38:26');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (170,19,1,'entrada',12,9,21,'2026-09-14',NULL,'2026-09-14 12:15:44');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (171,19,2,'saida',2,21,19,'2026-09-15','Venda balcão','2026-09-15 13:23:21');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (172,19,1,'saida',2,19,17,'2026-09-17','Venda para oficina parceira','2026-09-17 12:09:36');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (173,19,2,'saida',5,17,12,'2026-09-24','Venda pelo WhatsApp','2026-09-24 12:37:55');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (174,19,1,'saida',5,12,7,'2026-09-29','Venda pelo WhatsApp','2026-09-29 08:40:48');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (175,19,1,'entrada',9,7,16,'2026-10-05','Compra Distribuidora Paulista, NF 22044','2026-10-05 17:30:16');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (176,19,2,'saida',1,16,15,'2026-10-16','Uso interno na instalação','2026-10-16 13:28:57');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (177,19,1,'saida',4,15,11,'2026-10-31','Venda para cliente','2026-10-31 16:53:56');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (178,19,2,'entrada',15,11,26,'2026-11-09','Compra Baterias Moura (representante), NF 65996','2026-11-09 16:02:50');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (179,19,1,'saida',3,26,23,'2026-11-14',NULL,'2026-11-14 11:32:21');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (180,19,1,'saida',1,23,22,'2026-11-24','Venda balcão','2026-11-24 11:33:19');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (181,20,2,'saida',2,3,1,'2026-09-23','Venda pelo WhatsApp','2026-09-23 15:09:30');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (182,20,1,'entrada',7,1,8,'2026-09-28',NULL,'2026-09-28 13:07:32');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (183,20,1,'saida',1,8,7,'2026-10-02','Instalação em veículo de cliente','2026-10-02 12:09:14');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (184,20,1,'entrada',6,7,13,'2026-10-05','Compra Eletro Peças Brasil, NF 91438','2026-10-05 13:23:33');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (185,20,2,'saida',2,13,11,'2026-10-12',NULL,'2026-10-12 12:30:02');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (186,20,2,'entrada',11,11,22,'2026-10-19','Compra AutoSom Atacado, NF 19296','2026-10-19 14:19:33');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (187,20,2,'entrada',9,22,31,'2026-10-20','Compra Mega Som Distribuidora, NF 92485','2026-10-20 16:07:38');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (188,20,2,'saida',1,31,30,'2026-11-16',NULL,'2026-11-16 09:39:33');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (189,21,1,'saida',1,20,19,'2026-09-29','Venda para cliente','2026-09-29 10:05:58');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (190,21,1,'saida',1,19,18,'2026-10-12','Instalação em veículo de cliente','2026-10-12 13:44:42');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (191,21,1,'entrada',16,18,34,'2026-10-22','Compra LuzCar Importadora, NF 87636','2026-10-22 10:25:35');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (192,21,2,'saida',7,34,27,'2026-10-27','Venda para oficina parceira','2026-10-27 12:53:51');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (193,31,2,'entrada',5,0,5,'2026-08-12','Estoque inicial','2026-08-12 13:21:13');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (194,31,2,'saida',1,5,4,'2026-12-04','Venda pelo WhatsApp','2026-12-04 14:04:55');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (195,32,1,'entrada',5,0,5,'2026-08-28','Estoque inicial','2026-08-28 12:20:58');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (196,32,2,'saida',1,5,4,'2026-10-12','Venda balcão','2026-10-12 11:30:04');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (197,32,2,'saida',1,4,3,'2026-12-02','Venda para oficina parceira','2026-12-02 12:27:28');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (198,33,2,'entrada',10,0,10,'2026-07-09','Estoque inicial','2026-07-09 09:47:08');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (199,33,2,'saida',1,10,9,'2026-07-21','Instalação em veículo de cliente','2026-07-21 13:33:16');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (200,33,1,'saida',3,9,6,'2026-07-27','Venda balcão','2026-07-27 10:24:56');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (201,33,2,'saida',3,6,3,'2026-07-27','Venda para oficina parceira','2026-07-27 13:24:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (202,33,1,'saida',3,3,0,'2026-07-31','Venda balcão','2026-07-31 17:49:41');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (203,33,1,'entrada',9,0,9,'2026-10-19','Compra Baterias Moura (representante), NF 48227','2026-10-19 10:53:44');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (204,33,1,'saida',4,9,5,'2026-10-26','Venda para cliente','2026-10-26 12:59:36');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (205,33,2,'entrada',11,5,16,'2026-11-09','Compra LuzCar Importadora, NF 26685','2026-11-09 14:16:50');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (206,33,2,'entrada',9,16,25,'2026-11-20',NULL,'2026-11-20 14:25:22');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (207,33,1,'entrada',6,25,31,'2026-11-28',NULL,'2026-11-28 11:16:21');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (208,34,2,'entrada',7,0,7,'2026-11-13','Estoque inicial','2026-11-13 15:05:39');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (209,34,1,'saida',3,7,4,'2026-11-13','Venda para oficina parceira','2026-11-13 13:39:14');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (210,35,1,'entrada',3,0,3,'2026-08-12','Estoque inicial','2026-08-12 14:59:14');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (211,35,1,'entrada',7,3,10,'2026-08-12','Compra Eletro Peças Brasil, NF 18426','2026-08-12 15:58:27');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (212,35,1,'saida',1,10,9,'2026-08-13','Venda para cliente','2026-08-13 16:54:34');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (213,35,2,'saida',1,9,8,'2026-12-05','Instalação em veículo de cliente','2026-12-05 08:37:32');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (214,36,2,'entrada',10,0,10,'2026-08-13','Estoque inicial','2026-08-13 14:23:55');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (215,36,2,'saida',4,10,6,'2026-09-11','Instalação em veículo de cliente','2026-09-11 08:06:59');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (216,36,1,'entrada',15,6,21,'2026-09-15','Compra Baterias Moura (representante), NF 74133','2026-09-15 09:23:11');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (217,36,2,'saida',2,21,19,'2026-10-01','Uso interno na instalação','2026-10-01 14:34:58');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (218,36,1,'entrada',13,19,32,'2026-10-16','Compra LuzCar Importadora, NF 60202','2026-10-16 16:45:18');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (219,36,2,'entrada',7,32,39,'2026-10-29','Compra Eletro Peças Brasil, NF 42431','2026-10-29 12:01:35');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (220,36,1,'saida',4,39,35,'2026-11-14','Uso interno na instalação','2026-11-14 11:52:04');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (221,36,1,'saida',2,35,33,'2026-11-16','Venda pelo WhatsApp','2026-11-16 15:15:34');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (222,37,2,'entrada',6,0,6,'2026-07-21','Estoque inicial','2026-07-21 12:41:38');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (223,37,2,'saida',1,6,5,'2026-08-25','Venda balcão','2026-08-25 09:41:31');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (224,37,2,'entrada',5,5,10,'2026-09-19','Compra AutoSom Atacado, NF 49874','2026-09-19 12:22:40');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (225,37,2,'entrada',4,10,14,'2026-12-07','Compra LuzCar Importadora, NF 57664','2026-12-07 14:48:47');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (226,38,1,'entrada',3,0,3,'2026-07-11','Estoque inicial','2026-07-11 08:55:55');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (227,38,2,'saida',1,3,2,'2026-09-01',NULL,'2026-09-01 12:13:17');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (228,38,2,'saida',1,2,1,'2026-09-14','Venda para oficina parceira','2026-09-14 16:18:40');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (229,38,1,'saida',1,1,0,'2026-10-26','Venda pelo WhatsApp','2026-10-26 16:53:30');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (230,39,2,'entrada',4,0,4,'2026-07-20','Estoque inicial','2026-07-20 17:31:30');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (231,39,1,'saida',1,4,3,'2026-12-07',NULL,'2026-12-07 08:57:02');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (232,40,2,'entrada',9,0,9,'2026-07-02','Estoque inicial','2026-07-02 14:10:41');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (233,40,1,'saida',1,9,8,'2026-07-03','Instalação em veículo de cliente','2026-07-03 16:02:18');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (234,40,2,'saida',3,8,5,'2026-07-20','Venda pelo WhatsApp','2026-07-20 09:39:26');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (235,40,2,'saida',2,5,3,'2026-09-18','Venda pelo WhatsApp','2026-09-18 12:10:17');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (236,40,1,'entrada',7,3,10,'2026-10-29',NULL,'2026-10-29 13:53:07');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (237,41,1,'entrada',11,0,11,'2026-08-17','Estoque inicial','2026-08-17 14:54:44');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (238,41,1,'saida',2,11,9,'2026-08-24','Instalação em veículo de cliente','2026-08-24 14:54:20');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (239,41,2,'entrada',7,9,16,'2026-10-24','Compra Baterias Moura (representante), NF 83508','2026-10-24 11:47:27');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (240,41,2,'entrada',10,16,26,'2026-11-02','Compra Mega Som Distribuidora, NF 31330','2026-11-02 16:14:17');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (241,41,1,'entrada',7,26,33,'2026-11-17','Compra Baterias Moura (representante), NF 88315','2026-11-17 17:49:06');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (242,41,1,'saida',1,33,32,'2026-11-30',NULL,'2026-11-30 12:22:38');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (243,41,2,'saida',2,32,30,'2026-12-07','Uso interno na instalação','2026-12-07 10:25:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (244,42,1,'entrada',8,0,8,'2026-09-04','Estoque inicial','2026-09-04 17:01:35');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (245,42,1,'entrada',10,8,18,'2026-09-05','Compra AutoSom Atacado, NF 65241','2026-09-05 15:50:13');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (246,42,2,'entrada',9,18,27,'2026-09-11','Compra Distribuidora Paulista, NF 98302','2026-09-11 10:06:22');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (247,42,2,'entrada',9,27,36,'2026-09-28','Compra AutoSom Atacado, NF 85801','2026-09-28 15:01:10');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (248,42,2,'saida',1,36,35,'2026-10-02',NULL,'2026-10-02 16:46:47');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (249,43,1,'entrada',2,0,2,'2026-10-01','Estoque inicial','2026-10-01 10:50:23');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (250,43,2,'saida',1,2,1,'2026-12-08',NULL,'2026-12-08 15:51:34');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (251,44,1,'entrada',3,0,3,'2026-09-25','Estoque inicial','2026-09-25 09:11:59');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (252,44,1,'saida',2,3,1,'2026-09-26','Venda para cliente','2026-09-26 10:20:34');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (253,44,2,'entrada',4,1,5,'2026-10-17','Compra AutoSom Atacado, NF 68283','2026-10-17 16:06:52');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (254,44,1,'entrada',4,5,9,'2026-10-23','Compra Eletro Peças Brasil, NF 46745','2026-10-23 11:32:37');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (255,44,1,'saida',2,9,7,'2026-11-30','Instalação em veículo de cliente','2026-11-30 11:22:29');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (256,45,1,'entrada',3,0,3,'2026-10-26','Estoque inicial','2026-10-26 14:14:35');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (257,45,2,'saida',1,3,2,'2026-12-07','Venda balcão','2026-12-07 09:05:31');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (258,46,1,'entrada',4,0,4,'2026-07-02','Estoque inicial','2026-07-02 14:43:49');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (259,46,1,'saida',1,4,3,'2026-08-06','Instalação em veículo de cliente','2026-08-06 08:22:32');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (260,46,2,'saida',2,3,1,'2026-08-17',NULL,'2026-08-17 09:41:14');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (261,46,1,'entrada',4,1,5,'2026-09-21','Compra AutoSom Atacado, NF 5535','2026-09-21 15:18:37');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (262,47,2,'entrada',7,0,7,'2026-08-18','Estoque inicial','2026-08-18 09:29:20');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (263,47,1,'saida',3,7,4,'2026-10-30','Uso interno na instalação','2026-10-30 13:30:50');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (264,47,1,'saida',1,4,3,'2026-11-03','Uso interno na instalação','2026-11-03 11:06:11');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (265,47,1,'saida',2,3,1,'2026-11-17','Venda pelo WhatsApp','2026-11-17 16:58:26');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (266,47,1,'saida',1,1,0,'2026-11-19','Venda para cliente','2026-11-19 13:33:37');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (267,48,2,'entrada',4,0,4,'2026-09-02','Estoque inicial','2026-09-02 08:52:46');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (268,48,2,'saida',1,4,3,'2026-09-02','Venda para cliente','2026-09-02 15:42:59');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (269,48,1,'saida',1,3,2,'2026-09-07','Uso interno na instalação','2026-09-07 13:56:40');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (270,48,2,'saida',2,2,0,'2026-10-17',NULL,'2026-10-17 14:34:25');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (271,48,2,'entrada',3,0,3,'2026-11-20','Compra AutoSom Atacado, NF 25591','2026-11-20 13:02:02');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (272,49,1,'entrada',13,0,13,'2026-08-15','Estoque inicial','2026-08-15 13:26:57');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (273,49,2,'saida',3,13,10,'2026-08-28','Venda para oficina parceira','2026-08-28 10:08:38');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (274,49,1,'entrada',12,10,22,'2026-08-29','Compra AutoSom Atacado, NF 44751','2026-08-29 12:22:19');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (275,49,1,'saida',2,22,20,'2026-09-16','Venda para oficina parceira','2026-09-16 13:25:43');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (276,49,1,'saida',4,20,16,'2026-09-18','Venda pelo WhatsApp','2026-09-18 12:01:37');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (277,49,1,'saida',2,16,14,'2026-09-18','Venda pelo WhatsApp','2026-09-18 11:50:58');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (278,49,2,'saida',4,14,10,'2026-10-05',NULL,'2026-10-05 15:10:01');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (279,49,2,'saida',1,10,9,'2026-10-21',NULL,'2026-10-21 12:17:10');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (280,49,2,'saida',3,9,6,'2026-10-28','Instalação em veículo de cliente','2026-10-28 17:55:47');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (281,49,1,'saida',3,6,3,'2026-11-26',NULL,'2026-11-26 14:47:24');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (282,50,1,'entrada',6,0,6,'2026-11-26','Estoque inicial','2026-11-26 12:09:41');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (283,50,2,'saida',2,6,4,'2026-11-30','Uso interno na instalação','2026-11-30 08:26:12');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (284,51,1,'entrada',48,0,48,'2026-07-15','Estoque inicial','2026-07-15 16:38:52');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (285,51,2,'saida',9,48,39,'2026-07-21','Venda pelo WhatsApp','2026-07-21 15:30:49');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (286,51,2,'saida',2,39,37,'2026-08-22','Venda balcão','2026-08-22 09:37:30');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (287,51,2,'saida',18,37,19,'2026-08-27','Venda para oficina parceira','2026-08-27 13:35:01');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (288,51,1,'saida',2,19,17,'2026-08-27',NULL,'2026-08-27 11:02:35');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (289,51,2,'entrada',56,17,73,'2026-09-07','Compra Distribuidora Paulista, NF 93456','2026-09-07 16:27:53');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (290,51,1,'saida',14,73,59,'2026-09-14','Venda pelo WhatsApp','2026-09-14 11:11:41');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (291,51,1,'saida',15,59,44,'2026-10-02','Venda pelo WhatsApp','2026-10-02 08:34:45');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (292,51,1,'saida',1,44,43,'2026-10-19',NULL,'2026-10-19 11:18:42');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (293,51,1,'saida',5,43,38,'2026-10-19',NULL,'2026-10-19 12:49:14');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (294,51,1,'saida',9,38,29,'2026-10-23','Instalação em veículo de cliente','2026-10-23 12:10:08');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (295,51,1,'saida',15,29,14,'2026-11-13','Venda pelo WhatsApp','2026-11-13 14:22:58');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (296,51,1,'entrada',49,14,63,'2026-11-20','Compra Baterias Moura (representante), NF 68350','2026-11-20 17:24:25');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (297,52,1,'entrada',49,0,49,'2026-09-23','Estoque inicial','2026-09-23 15:53:11');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (298,52,1,'saida',25,49,24,'2026-10-05','Venda balcão','2026-10-05 09:12:40');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (299,52,1,'entrada',59,24,83,'2026-11-17',NULL,'2026-11-17 10:23:48');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (300,52,1,'entrada',46,83,129,'2026-11-25',NULL,'2026-11-25 16:21:02');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (301,52,1,'entrada',88,129,217,'2026-12-08','Compra Distribuidora Paulista, NF 84142','2026-12-08 12:33:46');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (302,53,2,'entrada',13,0,13,'2026-07-06','Estoque inicial','2026-07-06 15:45:43');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (303,53,2,'saida',4,13,9,'2026-08-12','Uso interno na instalação','2026-08-12 13:07:19');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (304,53,1,'saida',2,9,7,'2026-09-04','Venda para cliente','2026-09-04 10:19:24');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (305,53,2,'saida',5,7,2,'2026-09-21','Uso interno na instalação','2026-09-21 14:15:06');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (306,53,1,'entrada',17,2,19,'2026-09-25','Compra Mega Som Distribuidora, NF 69357','2026-09-25 12:17:18');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (307,53,1,'saida',5,19,14,'2026-10-20','Instalação em veículo de cliente','2026-10-20 10:41:14');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (308,53,2,'saida',4,14,10,'2026-11-16','Instalação em veículo de cliente','2026-11-16 08:34:16');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (309,54,2,'entrada',5,0,5,'2026-10-26','Estoque inicial','2026-10-26 12:47:36');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (310,54,1,'saida',2,5,3,'2026-10-27','Venda para oficina parceira','2026-10-27 10:15:14');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (311,54,2,'saida',3,3,0,'2026-11-04',NULL,'2026-11-04 14:53:24');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (312,55,1,'entrada',123,0,123,'2026-07-06','Estoque inicial','2026-07-06 15:41:18');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (313,55,1,'saida',5,123,118,'2026-08-26','Uso interno na instalação','2026-08-26 15:46:19');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (314,55,1,'entrada',112,118,230,'2026-09-12','Compra Mega Som Distribuidora, NF 67152','2026-09-12 13:47:40');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (315,55,1,'saida',46,230,184,'2026-09-14',NULL,'2026-09-14 13:39:22');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (316,55,2,'saida',25,184,159,'2026-09-24','Uso interno na instalação','2026-09-24 08:53:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (317,55,2,'entrada',140,159,299,'2026-10-17','Compra AutoSom Atacado, NF 27444','2026-10-17 15:31:21');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (318,55,1,'saida',42,299,257,'2026-10-19',NULL,'2026-10-19 12:55:05');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (319,55,1,'saida',5,257,252,'2026-11-02','Uso interno na instalação','2026-11-02 10:01:21');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (320,55,2,'entrada',77,252,329,'2026-11-04','Compra Eletro Peças Brasil, NF 99183','2026-11-04 13:21:34');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (321,55,1,'entrada',84,329,413,'2026-11-26','Compra Eletro Peças Brasil, NF 22241','2026-11-26 08:43:44');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (322,56,1,'entrada',124,0,124,'2026-08-03','Estoque inicial','2026-08-03 15:33:59');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (323,56,1,'saida',33,124,91,'2026-10-07',NULL,'2026-10-07 13:38:45');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (324,56,1,'saida',48,91,43,'2026-10-10','Venda pelo WhatsApp','2026-10-10 13:31:49');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (325,56,2,'entrada',147,43,190,'2026-10-12','Compra Eletro Peças Brasil, NF 61847','2026-10-12 08:42:51');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (326,56,2,'saida',46,190,144,'2026-11-18','Instalação em veículo de cliente','2026-11-18 14:58:47');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (327,57,2,'entrada',8,0,8,'2026-08-18','Estoque inicial','2026-08-18 10:45:25');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (328,57,1,'saida',2,8,6,'2026-08-31','Venda para oficina parceira','2026-08-31 10:50:42');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (329,57,1,'saida',1,6,5,'2026-10-26','Instalação em veículo de cliente','2026-10-26 13:57:16');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (330,58,1,'entrada',9,0,9,'2026-06-22','Estoque inicial','2026-06-22 09:14:13');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (331,58,1,'saida',1,9,8,'2026-07-06','Instalação em veículo de cliente','2026-07-06 16:19:18');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (332,58,2,'saida',2,8,6,'2026-08-08','Venda pelo WhatsApp','2026-08-08 15:53:53');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (333,58,2,'saida',1,6,5,'2026-08-31','Instalação em veículo de cliente','2026-08-31 12:31:29');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (334,58,1,'saida',1,5,4,'2026-09-28','Instalação em veículo de cliente','2026-09-28 16:55:47');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (335,58,1,'entrada',12,4,16,'2026-10-19','Compra Eletro Peças Brasil, NF 42399','2026-10-19 09:04:28');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (336,58,1,'saida',2,16,14,'2026-11-27',NULL,'2026-11-27 16:35:02');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (337,58,1,'saida',1,14,13,'2026-12-05','Venda pelo WhatsApp','2026-12-05 17:41:45');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (338,59,1,'entrada',10,0,10,'2026-10-29','Estoque inicial','2026-10-29 08:38:19');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (339,59,2,'saida',2,10,8,'2026-12-07','Uso interno na instalação','2026-12-07 14:14:35');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (340,60,1,'entrada',29,0,29,'2026-08-29','Estoque inicial','2026-08-29 17:17:59');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (341,60,1,'saida',8,29,21,'2026-09-05',NULL,'2026-09-05 15:46:08');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (342,60,1,'saida',8,21,13,'2026-09-07','Venda pelo WhatsApp','2026-09-07 08:56:45');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (343,60,1,'saida',9,13,4,'2026-10-01','Venda para oficina parceira','2026-10-01 09:25:20');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (344,60,2,'saida',4,4,0,'2026-10-14','Instalação em veículo de cliente','2026-10-14 12:16:26');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (345,60,1,'entrada',22,0,22,'2026-11-04','Compra LuzCar Importadora, NF 5134','2026-11-04 15:06:09');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (346,60,2,'saida',7,22,15,'2026-11-13','Venda para oficina parceira','2026-11-13 10:41:30');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (347,60,1,'saida',6,15,9,'2026-11-19','Venda para cliente','2026-11-19 10:09:02');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (348,60,2,'saida',7,9,2,'2026-11-27','Uso interno na instalação','2026-11-27 10:40:40');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (349,60,2,'saida',2,2,0,'2026-12-08',NULL,'2026-12-08 14:56:14');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (350,61,1,'entrada',12,0,12,'2026-09-28','Estoque inicial','2026-09-28 14:39:13');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (351,61,1,'saida',2,12,10,'2026-10-03','Instalação em veículo de cliente','2026-10-03 10:27:21');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (352,61,2,'saida',3,10,7,'2026-10-05','Instalação em veículo de cliente','2026-10-05 10:19:07');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (353,61,1,'saida',3,7,4,'2026-10-07','Venda para oficina parceira','2026-10-07 12:13:34');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (354,61,2,'entrada',16,4,20,'2026-10-12','Compra Distribuidora Paulista, NF 56684','2026-10-12 12:10:29');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (355,61,1,'saida',4,20,16,'2026-11-09','Uso interno na instalação','2026-11-09 16:11:44');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (356,61,2,'saida',4,16,12,'2026-11-19','Venda para oficina parceira','2026-11-19 16:27:13');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (357,62,2,'entrada',7,0,7,'2026-07-29','Estoque inicial','2026-07-29 15:40:55');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (358,62,2,'saida',1,7,6,'2026-10-17','Uso interno na instalação','2026-10-17 11:02:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (359,62,2,'saida',2,6,4,'2026-11-02','Venda para oficina parceira','2026-11-02 10:11:48');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (360,63,1,'entrada',7,0,7,'2026-10-12','Estoque inicial','2026-10-12 09:50:16');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (361,63,1,'saida',1,7,6,'2026-11-27','Venda para oficina parceira','2026-11-27 10:35:57');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (362,64,1,'entrada',9,0,9,'2026-07-18','Estoque inicial','2026-07-18 15:28:59');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (363,64,1,'saida',2,9,7,'2026-08-19','Venda balcão','2026-08-19 17:37:02');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (364,64,2,'saida',1,7,6,'2026-09-10','Venda para oficina parceira','2026-09-10 13:38:15');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (365,64,1,'saida',1,6,5,'2026-11-10','Venda para cliente','2026-11-10 17:20:09');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (366,64,1,'saida',1,5,4,'2026-11-30','Instalação em veículo de cliente','2026-11-30 17:46:03');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (367,65,1,'entrada',3,0,3,'2026-07-31','Estoque inicial','2026-07-31 08:49:45');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (368,65,1,'saida',1,3,2,'2026-08-03','Venda pelo WhatsApp','2026-08-03 12:50:38');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (369,65,2,'saida',2,2,0,'2026-08-14',NULL,'2026-08-14 09:43:55');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (370,65,1,'entrada',7,0,7,'2026-09-14','Compra AutoSom Atacado, NF 53008','2026-09-14 12:07:41');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (371,65,2,'saida',2,7,5,'2026-10-30','Instalação em veículo de cliente','2026-10-30 13:26:39');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (372,66,2,'entrada',4,0,4,'2026-07-27','Estoque inicial','2026-07-27 10:21:28');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (373,66,1,'saida',1,4,3,'2026-07-29','Venda para cliente','2026-07-29 12:47:46');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (374,66,1,'entrada',7,3,10,'2026-08-28','Compra LuzCar Importadora, NF 5025','2026-08-28 14:54:28');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (375,66,2,'entrada',6,10,16,'2026-09-14','Compra AutoSom Atacado, NF 95681','2026-09-14 08:09:02');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (376,67,1,'entrada',9,0,9,'2026-08-03','Estoque inicial','2026-08-03 08:01:45');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (377,67,2,'entrada',8,9,17,'2026-09-29','Compra Mega Som Distribuidora, NF 70927','2026-09-29 17:41:40');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (378,67,2,'saida',1,17,16,'2026-10-12',NULL,'2026-10-12 16:23:07');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (379,67,2,'saida',1,16,15,'2026-10-26',NULL,'2026-10-26 10:50:36');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (380,67,1,'saida',1,15,14,'2026-11-05','Venda para oficina parceira','2026-11-05 17:03:39');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (381,67,1,'saida',1,14,13,'2026-11-05','Venda pelo WhatsApp','2026-11-05 14:46:26');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (382,67,1,'saida',2,13,11,'2026-11-18','Venda para oficina parceira','2026-11-18 14:41:14');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (383,68,2,'entrada',5,0,5,'2026-08-08','Estoque inicial','2026-08-08 11:06:52');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (384,68,2,'saida',3,5,2,'2026-09-21','Venda balcão','2026-09-21 13:30:40');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (385,69,2,'entrada',24,0,24,'2026-09-08','Estoque inicial','2026-09-08 16:12:46');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (386,69,2,'saida',3,24,21,'2026-09-09','Venda pelo WhatsApp','2026-09-09 12:31:48');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (387,69,1,'saida',3,21,18,'2026-09-10',NULL,'2026-09-10 16:00:44');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (388,69,2,'saida',8,18,10,'2026-10-30','Uso interno na instalação','2026-10-30 14:28:16');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (389,69,1,'saida',4,10,6,'2026-12-05',NULL,'2026-12-05 16:19:07');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (390,70,1,'entrada',13,0,13,'2026-10-01','Estoque inicial','2026-10-01 10:10:49');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (391,70,1,'saida',3,13,10,'2026-11-24','Venda para oficina parceira','2026-11-24 13:56:45');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (392,71,2,'entrada',14,0,14,'2026-10-17','Estoque inicial','2026-10-17 11:11:18');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (393,71,1,'saida',5,14,9,'2026-10-27','Instalação em veículo de cliente','2026-10-27 16:06:16');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (394,71,2,'entrada',27,9,36,'2026-10-29','Compra Mega Som Distribuidora, NF 59129','2026-10-29 08:57:24');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (395,71,2,'saida',4,36,32,'2026-11-26','Uso interno na instalação','2026-11-26 08:28:15');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (396,71,1,'saida',2,32,30,'2026-12-07',NULL,'2026-12-07 17:29:05');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (397,72,2,'entrada',64,0,64,'2026-10-06','Estoque inicial','2026-10-06 11:54:53');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (398,72,1,'saida',1,64,63,'2026-10-12','Venda balcão','2026-10-12 12:35:44');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (399,72,2,'entrada',57,63,120,'2026-10-17',NULL,'2026-10-17 09:14:04');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (400,72,1,'saida',14,120,106,'2026-10-21','Instalação em veículo de cliente','2026-10-21 10:23:07');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (401,72,1,'entrada',56,106,162,'2026-10-22',NULL,'2026-10-22 16:13:23');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (402,72,2,'saida',17,162,145,'2026-10-26','Uso interno na instalação','2026-10-26 11:57:33');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (403,72,2,'entrada',64,145,209,'2026-11-11','Compra Mega Som Distribuidora, NF 67805','2026-11-11 13:07:38');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (404,72,1,'saida',13,209,196,'2026-11-13',NULL,'2026-11-13 11:45:29');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (405,72,1,'entrada',53,196,249,'2026-11-19','Compra AutoSom Atacado, NF 46867','2026-11-19 11:24:35');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (406,73,1,'entrada',12,0,12,'2026-07-27','Estoque inicial','2026-07-27 13:46:26');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (407,73,2,'saida',3,12,9,'2026-08-06','Venda para oficina parceira','2026-08-06 16:38:26');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (408,73,2,'saida',2,9,7,'2026-10-26',NULL,'2026-10-26 13:52:52');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (409,73,2,'saida',2,7,5,'2026-11-19','Instalação em veículo de cliente','2026-11-19 11:29:03');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (410,73,1,'entrada',12,5,17,'2026-12-03','Compra AutoSom Atacado, NF 13382','2026-12-03 17:46:37');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (411,74,2,'entrada',11,0,11,'2026-07-02','Estoque inicial','2026-07-02 16:26:00');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (412,74,1,'saida',2,11,9,'2026-09-01',NULL,'2026-09-01 10:50:10');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (413,74,1,'entrada',5,9,14,'2026-09-11','Compra AutoSom Atacado, NF 42888','2026-09-11 16:52:50');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (414,74,1,'saida',1,14,13,'2026-11-16','Instalação em veículo de cliente','2026-11-16 13:53:38');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (415,75,2,'entrada',6,0,6,'2026-11-24','Estoque inicial','2026-11-24 10:49:42');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (416,75,2,'saida',3,6,3,'2026-11-30','Venda para oficina parceira','2026-11-30 14:27:36');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (417,76,1,'entrada',15,0,15,'2026-08-28','Estoque inicial','2026-08-28 11:48:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (418,76,2,'saida',6,15,9,'2026-08-29','Instalação em veículo de cliente','2026-08-29 17:41:44');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (419,76,1,'saida',7,9,2,'2026-09-21','Venda pelo WhatsApp','2026-09-21 15:01:57');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (420,76,2,'saida',1,2,1,'2026-10-27',NULL,'2026-10-27 14:04:33');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (421,76,1,'saida',1,1,0,'2026-11-03','Instalação em veículo de cliente','2026-11-03 17:16:57');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (422,76,2,'entrada',17,0,17,'2026-11-04','Compra AutoSom Atacado, NF 67786','2026-11-04 16:11:05');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (423,76,2,'saida',6,17,11,'2026-11-20','Venda para cliente','2026-11-20 11:04:36');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (424,77,2,'entrada',3,0,3,'2026-07-27','Estoque inicial','2026-07-27 08:49:46');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (425,77,2,'saida',1,3,2,'2026-09-18','Venda pelo WhatsApp','2026-09-18 12:55:03');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (426,78,2,'entrada',48,0,48,'2026-09-05','Estoque inicial','2026-09-05 15:12:28');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (427,78,1,'saida',13,48,35,'2026-09-18','Venda balcão','2026-09-18 09:20:50');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (428,78,1,'saida',13,35,22,'2026-09-24',NULL,'2026-09-24 13:06:46');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (429,78,1,'entrada',43,22,65,'2026-09-25','Compra Eletro Peças Brasil, NF 28373','2026-09-25 09:31:19');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (430,78,1,'saida',4,65,61,'2026-10-26','Venda balcão','2026-10-26 10:16:18');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (431,78,2,'saida',13,61,48,'2026-11-02','Venda balcão','2026-11-02 14:47:34');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (432,78,2,'saida',7,48,41,'2026-11-09','Uso interno na instalação','2026-11-09 15:08:55');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (433,78,1,'saida',11,41,30,'2026-11-16','Venda balcão','2026-11-16 13:21:56');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (434,78,1,'saida',12,30,18,'2026-11-21','Venda balcão','2026-11-21 13:22:53');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (435,78,1,'entrada',27,18,45,'2026-11-30','Compra LuzCar Importadora, NF 50475','2026-11-30 08:48:40');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (436,79,1,'entrada',12,0,12,'2026-08-15','Estoque inicial','2026-08-15 15:54:39');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (437,79,2,'saida',1,12,11,'2026-11-16',NULL,'2026-11-16 15:07:16');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (438,79,1,'saida',5,11,6,'2026-11-19','Instalação em veículo de cliente','2026-11-19 09:52:22');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (439,79,2,'entrada',20,6,26,'2026-11-23',NULL,'2026-11-23 16:00:03');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (440,79,1,'saida',2,26,24,'2026-12-01','Uso interno na instalação','2026-12-01 12:23:11');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (441,79,1,'saida',3,24,21,'2026-12-07','Uso interno na instalação','2026-12-07 15:55:48');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (442,80,1,'entrada',12,0,12,'2026-09-12','Estoque inicial','2026-09-12 14:29:25');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (443,80,1,'saida',2,12,10,'2026-10-24',NULL,'2026-10-24 16:39:41');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (444,81,2,'entrada',6,0,6,'2026-08-14','Estoque inicial','2026-08-14 11:50:13');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (445,81,1,'saida',1,6,5,'2026-09-10','Instalação em veículo de cliente','2026-09-10 11:12:01');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (446,81,2,'entrada',7,5,12,'2026-12-04','Compra Baterias Moura (representante), NF 28083','2026-12-04 12:29:28');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (447,82,2,'entrada',6,0,6,'2026-07-03','Estoque inicial','2026-07-03 10:51:16');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (448,82,1,'entrada',5,6,11,'2026-07-21','Compra Baterias Moura (representante), NF 81913','2026-07-21 08:47:58');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (449,82,2,'saida',3,11,8,'2026-08-08','Uso interno na instalação','2026-08-08 13:26:01');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (450,82,2,'saida',3,8,5,'2026-08-24',NULL,'2026-08-24 12:46:11');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (451,82,1,'saida',1,5,4,'2026-09-21','Instalação em veículo de cliente','2026-09-21 15:32:51');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (452,82,1,'saida',2,4,2,'2026-10-05','Venda pelo WhatsApp','2026-10-05 11:25:46');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (453,83,2,'entrada',5,0,5,'2026-08-08','Estoque inicial','2026-08-08 12:30:15');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (454,83,1,'entrada',6,5,11,'2026-09-03',NULL,'2026-09-03 10:14:00');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (455,83,1,'saida',1,11,10,'2026-10-15','Instalação em veículo de cliente','2026-10-15 15:39:13');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (456,83,2,'saida',1,10,9,'2026-11-06','Venda balcão','2026-11-06 09:34:05');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (457,83,2,'saida',1,9,8,'2026-11-09','Instalação em veículo de cliente','2026-11-09 12:52:47');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (458,83,2,'saida',1,8,7,'2026-12-05','Uso interno na instalação','2026-12-05 17:41:43');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (459,84,1,'entrada',3,0,3,'2026-09-15','Estoque inicial','2026-09-15 11:50:12');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (460,84,1,'saida',2,3,1,'2026-10-08','Venda balcão','2026-10-08 08:05:53');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (461,84,1,'entrada',2,1,3,'2026-11-16','Compra Eletro Peças Brasil, NF 22386','2026-11-16 16:58:49');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (462,85,1,'entrada',5,0,5,'2026-08-15','Estoque inicial','2026-08-15 12:36:26');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (463,85,1,'saida',2,5,3,'2026-12-05','Venda pelo WhatsApp','2026-12-05 14:05:42');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (464,86,2,'entrada',3,0,3,'2026-06-22','Estoque inicial','2026-06-22 14:39:13');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (465,86,2,'saida',1,3,2,'2026-09-09','Instalação em veículo de cliente','2026-09-09 12:58:59');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (466,86,2,'saida',1,2,1,'2026-11-04','Instalação em veículo de cliente','2026-11-04 12:57:19');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (467,86,2,'saida',1,1,0,'2026-11-16',NULL,'2026-11-16 17:49:36');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (468,86,1,'entrada',3,0,3,'2026-11-18','Compra Eletro Peças Brasil, NF 21131','2026-11-18 12:16:06');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (469,86,1,'saida',1,3,2,'2026-11-30','Instalação em veículo de cliente','2026-11-30 09:51:43');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (470,87,1,'entrada',3,0,3,'2026-09-28','Estoque inicial','2026-09-28 14:30:15');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (471,87,1,'saida',1,3,2,'2026-10-19','Venda para oficina parceira','2026-10-19 14:56:08');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (472,88,2,'entrada',2,0,2,'2026-10-01','Estoque inicial','2026-10-01 13:09:56');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (473,88,1,'entrada',3,2,5,'2026-11-02','Compra Baterias Moura (representante), NF 58232','2026-11-02 13:01:18');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (474,89,1,'entrada',7,0,7,'2026-08-22','Estoque inicial','2026-08-22 17:36:41');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (475,89,2,'entrada',9,7,16,'2026-09-08','Compra Mega Som Distribuidora, NF 2722','2026-09-08 10:59:30');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (476,89,2,'saida',2,16,14,'2026-09-18','Venda para oficina parceira','2026-09-18 14:07:27');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (477,89,1,'saida',3,14,11,'2026-09-25','Venda pelo WhatsApp','2026-09-25 09:38:48');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (478,89,1,'saida',1,11,10,'2026-09-28','Venda pelo WhatsApp','2026-09-28 17:51:38');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (479,89,2,'saida',1,10,9,'2026-10-09','Venda para oficina parceira','2026-10-09 12:21:45');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (480,89,2,'saida',3,9,6,'2026-10-23',NULL,'2026-10-23 10:13:54');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (481,89,2,'saida',1,6,5,'2026-10-26','Venda pelo WhatsApp','2026-10-26 16:04:17');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (482,89,2,'saida',3,5,2,'2026-10-27',NULL,'2026-10-27 11:39:40');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (483,89,1,'entrada',11,2,13,'2026-11-12','Compra Eletro Peças Brasil, NF 65197','2026-11-12 12:05:32');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (484,89,1,'saida',1,13,12,'2026-11-19','Venda balcão','2026-11-19 17:28:41');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (485,89,1,'saida',1,12,11,'2026-11-28','Venda balcão','2026-11-28 13:06:50');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (486,89,1,'saida',1,11,10,'2026-12-07','Venda para oficina parceira','2026-12-07 15:08:07');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (487,90,1,'entrada',7,0,7,'2026-11-13','Estoque inicial','2026-11-13 08:20:04');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (488,90,2,'saida',2,7,5,'2026-11-26','Venda para oficina parceira','2026-11-26 08:16:01');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (489,90,1,'saida',3,5,2,'2026-12-04','Uso interno na instalação','2026-12-04 08:19:53');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (490,91,2,'entrada',4,0,4,'2026-07-31','Estoque inicial','2026-07-31 08:51:25');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (491,91,1,'saida',2,4,2,'2026-08-01','Venda para oficina parceira','2026-08-01 11:17:23');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (492,91,1,'entrada',5,2,7,'2026-08-03','Compra LuzCar Importadora, NF 32711','2026-08-03 11:52:42');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (493,91,1,'saida',1,7,6,'2026-08-14',NULL,'2026-08-14 17:31:23');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (494,92,2,'entrada',8,0,8,'2026-07-13','Estoque inicial','2026-07-13 13:58:49');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (495,92,2,'saida',2,8,6,'2026-07-15','Uso interno na instalação','2026-07-15 09:19:56');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (496,92,2,'saida',2,6,4,'2026-08-13',NULL,'2026-08-13 16:43:12');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (497,92,1,'saida',2,4,2,'2026-09-10','Instalação em veículo de cliente','2026-09-10 17:36:13');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (498,92,2,'saida',1,2,1,'2026-10-22','Venda para cliente','2026-10-22 09:51:29');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (499,92,2,'entrada',8,1,9,'2026-12-02','Compra Baterias Moura (representante), NF 7932','2026-12-02 08:28:47');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (500,93,1,'entrada',9,0,9,'2026-07-24','Estoque inicial','2026-07-24 14:49:30');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (501,93,2,'saida',1,9,8,'2026-08-07','Uso interno na instalação','2026-08-07 10:41:07');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (502,93,1,'saida',3,8,5,'2026-08-26','Venda balcão','2026-08-26 10:57:08');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (503,93,2,'saida',1,5,4,'2026-10-19','Uso interno na instalação','2026-10-19 14:42:17');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (504,93,2,'entrada',12,4,16,'2026-10-29',NULL,'2026-10-29 12:40:03');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (505,93,1,'entrada',9,16,25,'2026-10-30','Compra Distribuidora Paulista, NF 93219','2026-10-30 11:13:25');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (506,93,1,'saida',1,25,24,'2026-11-13',NULL,'2026-11-13 10:06:57');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (507,93,1,'saida',1,24,23,'2026-11-18','Venda balcão','2026-11-18 08:54:30');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (508,93,1,'saida',1,23,22,'2026-11-18','Venda para cliente','2026-11-18 16:11:37');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (509,93,1,'saida',4,22,18,'2026-11-20','Venda pelo WhatsApp','2026-11-20 16:14:39');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (510,93,2,'entrada',9,18,27,'2026-11-26','Compra LuzCar Importadora, NF 65018','2026-11-26 14:38:22');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (511,94,2,'entrada',14,0,14,'2026-08-24','Estoque inicial','2026-08-24 16:27:52');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (512,94,2,'entrada',8,14,22,'2026-10-06','Compra Baterias Moura (representante), NF 6320','2026-10-06 10:24:17');
INSERT INTO `movimentacoes` (`id`, `item_id`, `usuario_id`, `tipo`, `quantidade`, `estoque_antes`, `estoque_depois`, `data`, `observacao`, `criado_em`) VALUES (513,94,1,'saida',3,22,19,'2026-11-09','Venda pelo WhatsApp','2026-11-09 14:37:51');

INSERT INTO alertas (
    item_id,
    tipo,
    visualizado
) VALUES
      (7, 'estoque_baixo', 0),
      (13, 'estoque_baixo', 0),
      (17, 'estoque_baixo', 0),
      (20, 'estoque_baixo', 0);

CREATE OR REPLACE VIEW vw_alertas_estoque AS
SELECT
    i.id AS item_id,
    i.atualizado_em AS data_ocorrencia,
    i.nome AS item_nome,
    c.nome AS categoria_nome,
    u.abreviacao AS unidade_medida,
    i.quantidade_atual AS quantidade_atual,
    i.quantidade_minima AS quantidade_minima,
    CASE
        WHEN i.quantidade_atual = 0 THEN 'zerado'
        ELSE 'estoque_baixo'
        END AS tipo_alerta
FROM itens i
         INNER JOIN categorias c
                    ON i.categoria_id = c.id
         INNER JOIN unidades u
                    ON i.unidade_id = u.id
WHERE i.ativo = 1
  AND i.quantidade_atual <= i.quantidade_minima;

CREATE OR REPLACE VIEW vw_relatorio AS
SELECT
    (
        SELECT COUNT(*)
        FROM itens
        WHERE ativo = TRUE
    ) AS total_itens,
    (
        SELECT COUNT(*)
        FROM itens
        WHERE quantidade_atual > quantidade_minima
          AND ativo = TRUE
    ) AS itens_ok,
    (
        SELECT COUNT(*)
        FROM itens
        WHERE quantidade_atual <= quantidade_minima
          AND quantidade_atual > 0
          AND ativo = TRUE
    ) AS itens_alerta,
    (
        SELECT COUNT(*)
        FROM itens
        WHERE quantidade_atual = 0
          AND ativo = TRUE
    ) AS itens_zerados,
    (
        SELECT i.nome
        FROM movimentacoes m
                 INNER JOIN itens i
                            ON m.item_id = i.id
        ORDER BY m.criado_em DESC
         LIMIT 1
    ) AS ultima_mov_item,
    (
        SELECT tipo
        FROM movimentacoes
        ORDER BY criado_em DESC
        LIMIT 1
    ) AS ultima_mov_tipo,
    (
        SELECT criado_em
        FROM movimentacoes
        ORDER BY criado_em DESC
        LIMIT 1
    ) AS ultima_mov_data;

CREATE TABLE clientes (
                          id INT NOT NULL AUTO_INCREMENT,
                          nome VARCHAR(255) NOT NULL,
                          telefone VARCHAR(30) DEFAULT NULL,
                          criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                          PRIMARY KEY (id),
                          KEY idx_clientes_nome (nome)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

CREATE TABLE orcamentos (
                            id INT NOT NULL AUTO_INCREMENT,
                            cliente_id INT NOT NULL,
                            usuario_id INT DEFAULT NULL,
                            status VARCHAR(20) NOT NULL DEFAULT 'PENDENTE',
                            observacao VARCHAR(500) DEFAULT NULL,
                            valor_total DOUBLE DEFAULT NULL,
                            criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                            atualizado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
                                ON UPDATE CURRENT_TIMESTAMP,
                            PRIMARY KEY (id),
                            KEY fk_orcamentos_cliente (cliente_id),
                            KEY fk_orcamentos_usuario (usuario_id),
                            CONSTRAINT fk_orcamentos_cliente
                                FOREIGN KEY (cliente_id)
                                    REFERENCES clientes (id),
                            CONSTRAINT fk_orcamentos_usuario
                                FOREIGN KEY (usuario_id)
                                    REFERENCES usuarios (id),
                            CONSTRAINT chk_orcamentos_status
                                CHECK (
                                    status IN (
                                               'PENDENTE',
                                               'ACEITO',
                                               'REJEITADO',
                                               'CONCLUIDO'
                                        )
                                    )
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

CREATE TABLE orcamento_itens (
                                 id INT NOT NULL AUTO_INCREMENT,
                                 orcamento_id INT NOT NULL,
                                 item_id INT DEFAULT NULL,
                                 descricao VARCHAR(255) NOT NULL,
                                 quantidade INT NOT NULL,
                                 preco_unitario DOUBLE NOT NULL,
                                 PRIMARY KEY (id),
                                 KEY fk_orcamento_itens_orcamento (orcamento_id),
                                 KEY fk_orcamento_itens_item (item_id),
                                 CONSTRAINT fk_orcamento_itens_orcamento
                                     FOREIGN KEY (orcamento_id)
                                         REFERENCES orcamentos (id),
                                 CONSTRAINT fk_orcamento_itens_item
                                     FOREIGN KEY (item_id)
                                         REFERENCES itens (id),
                                 CONSTRAINT chk_orcamento_itens_quantidade
                                     CHECK (quantidade > 0)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

CREATE TABLE encomendas (
                            id INT NOT NULL AUTO_INCREMENT,
                            orcamento_id INT NOT NULL,
                            orcamento_item_id INT NOT NULL,
                            item_id INT DEFAULT NULL,
                            descricao VARCHAR(255) NOT NULL,
                            quantidade INT NOT NULL,
                            status VARCHAR(20) NOT NULL DEFAULT 'PENDENTE',
                            criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                            recebida_em DATETIME DEFAULT NULL,
                            concluida_em DATETIME DEFAULT NULL,
                            PRIMARY KEY (id),
                            KEY fk_encomendas_orcamento (orcamento_id),
                            KEY fk_encomendas_orcamento_item (orcamento_item_id),
                            KEY fk_encomendas_item (item_id),
                            CONSTRAINT fk_encomendas_orcamento
                                FOREIGN KEY (orcamento_id)
                                    REFERENCES orcamentos (id),
                            CONSTRAINT fk_encomendas_orcamento_item
                                FOREIGN KEY (orcamento_item_id)
                                    REFERENCES orcamento_itens (id),
                            CONSTRAINT fk_encomendas_item
                                FOREIGN KEY (item_id)
                                    REFERENCES itens (id),
                            CONSTRAINT chk_encomendas_status
                                CHECK (
                                    status IN (
                                               'PENDENTE',
                                               'RECEBIDA',
                                               'CONCLUIDA'
                                        )
                                    )
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

  CREATE TABLE tokens_recuperacao_senha (
                                id BIGINT NOT NULL AUTO_INCREMENT,
                                token_hash VARCHAR(100) NOT NULL,
                                expira_em TIMESTAMP NOT NULL,
                                usado_em TIMESTAMP NULL,
                                criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                usuario_id INT NOT NULL,
                                PRIMARY KEY (id),
                                KEY idx_token_recuperacao_usuario (usuario_id),
                                CONSTRAINT fk_tokens_recuperacao_usuario
                                    FOREIGN KEY (usuario_id)
                                        REFERENCES usuarios(id)
                                        ON DELETE CASCADE
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;