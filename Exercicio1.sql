-- Tabela para o Cardápio (Catálogo de Cafés)
CREATE TABLE cardapio (
    nome_cafe VARCHAR(100) PRIMARY KEY, -- Nome único do café, usado como chave primária
    descricao TEXT NOT NULL,
    preco_unitario NUMERIC(10, 2) NOT NULL CHECK (preco_unitario >= 0)
);

-- Tabela para a Comanda (Venda)
CREATE TABLE comanda (
    codigo_comanda SERIAL PRIMARY KEY, -- Código único da comanda (gerado automaticamente)
    data_comanda DATE NOT NULL,
    numero_mesa INTEGER NOT NULL CHECK (numero_mesa > 0),
    nome_cliente VARCHAR(100)
);

-- Tabela de Itens da Comanda (Muitos para muitos com dados extras)
CREATE TABLE item_comanda (
    codigo_comanda INTEGER REFERENCES comanda(codigo_comanda) ON DELETE CASCADE, -- Chave estrangeira para a Comanda
    nome_cafe VARCHAR(100) REFERENCES cardapio(nome_cafe) ON DELETE RESTRICT, -- Chave estrangeira para o Cardápio
    quantidade INTEGER NOT NULL CHECK (quantidade > 0),

    -- Restrição para garantir que um mesmo café não seja inserido duas vezes na mesma comanda
    PRIMARY KEY (codigo_comanda, nome_cafe)
);
