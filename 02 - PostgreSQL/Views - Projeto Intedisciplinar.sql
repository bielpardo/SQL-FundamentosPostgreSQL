/***************************
VIEWS - Projeto Insterdisciplinar - HASTYBARBER
****************************/

-- View 1 - Agendamento detalhado
CREATE OR REPLACE VIEW vw_agendamentos AS
SELECT 
    a.id_agendamento,
    a.data,
    a.status,
    u.nome AS nome_cliente,
    ub.nome AS nome_barbeiro,
    br.nome AS nome_barbearia,
    br.endereco AS endereco_barbearia
FROM agendamentos a
INNER JOIN usuarios u ON a.id_usuario = u.id_usuario
INNER JOIN barbeiros b ON a.id_barbeiro = b.id_barbeiro
INNER JOIN usuarios ub ON b.id_usuario = ub.id_usuario
INNER JOIN barbearias br ON a.id_barbearia = br.id_barbearia;


-- View 2 - Agendamentos Cancelados ou Não Comparecidos por Barbearia
CREATE OR REPLACE VIEW vw_agendamentos_cancelados_nao_compareceu AS
SELECT 
    br.id_barbearia,
    br.nome AS nome_barbearia,
    COUNT(a.id_agendamento) AS total_cancelados_ou_faltas
FROM agendamentos a
INNER JOIN barbearias br ON a.id_barbearia = br.id_barbearia
WHERE a.status IN ('cancelado', 'nao_compareceu')
GROUP BY br.id_barbearia, br.nome;

-- View 3 - Total de agendamentos realizados por cada barbeiro, agrupado por barbearia.
CREATE OR REPLACE VIEW vw_agendamentos_por_barbeiro AS
SELECT 
    br.nome AS nome_barbearia,
    u.nome AS nome_barbeiro,
    COUNT(a.id_agendamento) AS total_agendamentos
FROM barbeiros b
INNER JOIN usuarios u ON b.id_usuario = u.id_usuario
INNER JOIN barbearias br ON b.id_barbearia = br.id_barbearia
INNER JOIN agendamentos a ON a.id_barbeiro = b.id_barbeiro
GROUP BY br.nome, u.nome
ORDER BY total_agendamentos DESC;

