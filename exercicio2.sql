-- Inserir dados no Cardápio
INSERT INTO cardapio (nome_cafe, descricao, preco_unitario) VALUES
('Expresso', 'Café puro, concentrado e forte, extraído sob alta pressão.', 5.00),
('Cappuccino', 'Café expresso com leite vaporizado e espuma de leite.', 8.50),
('Latte', 'Café expresso com uma grande porção de leite vaporizado.', 7.00),
('Mocaccino', 'Cappuccino com calda de chocolate e chantilly.', 10.00),
('Café Coado', 'Café passado em filtro, suave e aromático.', 4.50);

-- Inserir dados nas Comandas
INSERT INTO comanda (data_comanda, numero_mesa, nome_cliente) VALUES
('2025-10-20', 5, 'Maria da Silva'), -- Comanda 1
('2025-10-20', 2, 'João dos Santos'), -- Comanda 2
('2025-10-21', 8, 'Ana Oliveira'), -- Comanda 3
('2025-10-21', 5, 'Maria da Silva'), -- Comanda 4
('2025-10-22', 1, 'Pedro Souza'); -- Comanda 5

-- Inserir dados nos Itens das Comandas

-- Comanda 1 (Maria - 20/10)
INSERT INTO item_comanda (codigo_comanda, nome_cafe, quantidade) VALUES
(1, 'Expresso', 2),
(1, 'Latte', 1);

-- Comanda 2 (João - 20/10)
INSERT INTO item_comanda (codigo_comanda, nome_cafe, quantidade) VALUES
(2, 'Cappuccino', 1);

-- Comanda 3 (Ana - 21/10) - Mais de um tipo de café
INSERT INTO item_comanda (codigo_comanda, nome_cafe, quantidade) VALUES
(3, 'Expresso', 1),
(3, 'Café Coado', 2),
(3, 'Mocaccino', 1);

-- Comanda 4 (Maria - 21/10)
INSERT INTO item_comanda (codigo_comanda, nome_cafe, quantidade) VALUES
(4, 'Latte', 2);

-- Comanda 5 (Pedro - 22/10) - Mais de um tipo de café
INSERT INTO item_comanda (codigo_comanda, nome_cafe, quantidade) VALUES
(5, 'Cappuccino', 2),
(5, 'Café Coado', 1);