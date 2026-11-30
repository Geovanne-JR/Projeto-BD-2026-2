-- =====================================================================
-- Projeto de Banco de Dados — Entrega final
-- View, Procedure e Triggers
-- Executar DEPOIS de schema.sql.
-- =====================================================================


-- ---------------------------------------------------------------------
-- VIEW: histórico de requisições já "traduzido" para leitura humana.
-- Junta 5 tabelas (requisicoes, dispositivo, usuarios, dominio,
-- cat_dominio). Usada pela aba "Histórico DNS" da aplicação.
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_historico_requisicoes AS
SELECT r.id_requisicao,
       r.data_hora,
       r.iddispositivo      AS mac_address,
       d.nome_dispositivo,
       u.nome               AS dono,
       dm.nome_dominio,
       c.nome_categoria,
       c.nivel_risco,
       r.status,
       r.tempo_resposta_ms
FROM requisicoes r
JOIN dispositivo d       ON d.mac_address  = r.iddispositivo
LEFT JOIN usuarios u     ON u.id_usuario   = d.idusuarios
JOIN dominio dm          ON dm.id_dominio  = r.iddominio
LEFT JOIN cat_dominio c  ON c.id_categoria = dm.idcat_dominio;


