-- ========================================================
-- PORTFÓLIO DE SQL PARA QUALITY ASSURANCE (QA)
-- Autor: Alessandro Carvalho Santos
-- Objetivo: Validação de regras de negócio e massa de dados
-- ========================================================

USE cadastro;

-- --------------------------------------------------------
-- 1. SELEÇÕES E FILTROS BÁSICOS (Massa de Dados / Paginação)
-- --------------------------------------------------------
SELECT * FROM empresa;

-- Filtro de salários ordenado do maior para o menor
SELECT * FROM empresa WHERE salario > 6000 ORDER BY salario DESC;

-- Paginação e busca por intervalos de valores
SELECT * FROM empresa WHERE salario BETWEEN 5000 AND 9000;

-- Busca textual utilizando operadores coringas (LIKE)
SELECT * FROM empresa WHERE NOME LIKE 'B%';
SELECT * FROM empresa WHERE cargos LIKE 'Desenvolvedor%' AND salario > 5000;


-- --------------------------------------------------------
-- 2. CONSULTAS AVANÇADAS, CÁLCULOS E FUNÇÕES DE DATA
-- --------------------------------------------------------
-- Soma total da folha de pagamento (Regra de Negócio Financeira)
SELECT SUM(salario) AS folha_pagamento_total FROM empresa;

-- Validação de filtros por período de contratação (Últimos 5 anos)
SELECT * FROM empresa WHERE datadecontratacao >= CURDATE() - INTERVAL 5 YEAR;

-- Cálculo dinâmico de tempo de casa e estimativa de ganho acumulado
SELECT nome, 
       TIMESTAMPDIFF(YEAR, datadecontratacao, CURDATE()) AS anos_empresa,
       salario,
       TIMESTAMPDIFF(YEAR, datadecontratacao, CURDATE()) * salario AS total_ganho_estimado
FROM empresa
ORDER BY anos_empresa ASC;


-- --------------------------------------------------------
-- 3. MANIPULAÇÃO DE DADOS (Ciclo de Vida do Registro / DML)
-- --------------------------------------------------------
-- Desativando a trava safe update do Workbench para os testes
SET SQL_SAFE_UPDATES = 0;

-- Teste de persistência: Inserindo um novo colaborador
INSERT INTO empresa (nome, datadenascimento, datadecontratacao, cargos, salario)
VALUES ('Alessandro Santos', '1995-01-01', CURDATE(), 'Analista de QA', 5500.00);

-- Teste de edição: Atualizando cargo e salário (Cenário de Promoção)
UPDATE empresa 
SET cargos = 'QA Lead', salario = 8000.00 
WHERE nome = 'Alessandro Santos';

-- Teste de remoção: Deletando o registro de teste do banco
DELETE FROM empresa 
WHERE nome = 'Alessandro Santos';