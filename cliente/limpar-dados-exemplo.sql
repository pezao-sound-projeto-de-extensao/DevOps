
SET FOREIGN_KEY_CHECKS = 0;

DELETE FROM encomendas;
DELETE FROM orcamento_itens;
DELETE FROM orcamentos;
DELETE FROM clientes;
DELETE FROM alertas;
DELETE FROM arquivos;
DELETE FROM movimentacoes;
DELETE FROM itens;
DELETE FROM refresh_tokens;
DELETE FROM tokens_recuperacao_senha;
DELETE FROM usuarios WHERE email <> 'adm@email.com';

ALTER TABLE encomendas AUTO_INCREMENT = 1;
ALTER TABLE orcamento_itens AUTO_INCREMENT = 1;
ALTER TABLE orcamentos AUTO_INCREMENT = 1;
ALTER TABLE clientes AUTO_INCREMENT = 1;
ALTER TABLE alertas AUTO_INCREMENT = 1;
ALTER TABLE arquivos AUTO_INCREMENT = 1;
ALTER TABLE movimentacoes AUTO_INCREMENT = 1;
ALTER TABLE itens AUTO_INCREMENT = 1;
ALTER TABLE usuarios AUTO_INCREMENT = 2;

SET FOREIGN_KEY_CHECKS = 1;
