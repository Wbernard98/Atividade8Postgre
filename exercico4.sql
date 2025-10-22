SELECT
    c.data_comanda,
    SUM(i.quantidade * d.preco_unitario) AS total_faturamento_dia
FROM
    comanda c
JOIN
    item_comanda i ON c.codigo_comanda = i.codigo_comanda
JOIN
    cardapio d ON i.nome_cafe = d.nome_cafe
GROUP BY
    c.data_comanda
ORDER BY
    c.data_comanda ASC;