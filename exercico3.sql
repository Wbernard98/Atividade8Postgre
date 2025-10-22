SELECT
    c.codigo_comanda,
    c.data_comanda,
    c.numero_mesa,
    c.nome_cliente,
    SUM(i.quantidade * d.preco_unitario) AS valor_total_comanda,
    COUNT(i.nome_cafe) AS tipos_de_cafe
FROM
    comanda c
JOIN
    item_comanda i ON c.codigo_comanda = i.codigo_comanda
JOIN
    cardapio d ON i.nome_cafe = d.nome_cafe
GROUP BY
    c.codigo_comanda, c.data_comanda, c.numero_mesa, c.nome_cliente
HAVING
    COUNT(i.nome_cafe) > 1 -- Filtra apenas as comandas com mais de um tipo de café
ORDER BY
    c.data_comanda ASC,
    c.codigo_comanda ASC;