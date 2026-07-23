-- Relatório que verifica se o consultor bateu a meta
SELECT 
    c.nome AS Consultor,
    c.meta_mensal AS Meta,
    SUM(v.valor_contrato) AS Total_Vendido,
    CASE 
        WHEN SUM(v.valor_contrato) >= c.meta_mensal THEN 'META BATINGA! 🎉'
        ELSE 'Abaixo da Meta'
    END AS Status_Meta
FROM Consultores c
JOIN Vendas v ON c.id_consultor = v.id_consultor
GROUP BY c.id_consultor, c.nome, c.meta_mensal;