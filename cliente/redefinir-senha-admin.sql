UPDATE usuarios
SET senha_hash = '$2a$10$FsYqdmjvhmmXTShZNqhGt.g8HHniASRM49aw5FP0GKKD1T0T4Rlkq', ativo = 1
WHERE email = 'adm@email.com';

DELETE refresh_tokens FROM refresh_tokens
JOIN usuarios ON usuarios.id = refresh_tokens.usuario_id
WHERE usuarios.email = 'adm@email.com';
