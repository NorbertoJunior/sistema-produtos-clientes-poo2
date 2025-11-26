-- Banco de dados: Lucas Raphael 2525518, Mateus Rodrigues  2503700, Norberto Junior 2209136

-- Tabela ENDERECOS
CREATE TABLE enderecos (
    id_endereco SERIAL PRIMARY KEY,
    rua VARCHAR(255) NOT NULL,
    numero INT NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    estado VARCHAR(50) NOT NULL
);

-- Tabela PESSOAS, Referencia ENDERECOS
CREATE TABLE pessoas (
    cpf VARCHAR(14) PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    id_endereco INT NOT NULL,
    
    CONSTRAINT fk_endereco_pessoa
        FOREIGN KEY (id_endereco)
        REFERENCES enderecos (id_endereco) 
);

-- Tabela FUNCIONARIOS, Referencia PESSOAS
CREATE TABLE funcionarios (
    cpf VARCHAR(14) PRIMARY KEY,
    matricula INT UNIQUE NOT NULL, 
    
    CONSTRAINT fk_pessoa_funcionario
        FOREIGN KEY (cpf)
        REFERENCES pessoas (cpf)
);

-- Tabela CLIENTES, Referencia PESSOAS e FUNCIONARIOS
CREATE TABLE clientes (
    cpf VARCHAR(14) PRIMARY KEY,
    id_cliente VARCHAR(50) UNIQUE NOT NULL, 
    cpf_vendedor VARCHAR(14), 
    
    CONSTRAINT fk_pessoa_cliente
        FOREIGN KEY (cpf)
        REFERENCES pessoas (cpf),
    
    CONSTRAINT fk_vendedor_cliente
        FOREIGN KEY (cpf_vendedor)
        REFERENCES funcionarios (cpf)
);



-- Tabela MATERIAIS
CREATE TABLE materiais (
    codigo INT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    valor DECIMAL(10, 2) NOT NULL,
    quantidade INT NOT NULL,
    tipo_material VARCHAR(50) NOT NULL
);

-- Tabela Subclasse CARPINTARIA, Referencia MATERIAIS
CREATE TABLE materiais_carpintaria (
    codigo INT PRIMARY KEY,
    tipo_madeira VARCHAR(100) NOT NULL,
    espessura DECIMAL(5, 2) NOT NULL,
    CONSTRAINT fk_material_carpintaria
        FOREIGN KEY (codigo)
        REFERENCES materiais (codigo)
);

-- Tabela Subclasse ALVENARIA, Referencia MATERIAIS
CREATE TABLE materiais_alvenaria (
    codigo INT PRIMARY KEY,
    tipo_alvenaria VARCHAR(100) NOT NULL,
    unidade_medida VARCHAR(50) NOT NULL,
    CONSTRAINT fk_material_alvenaria
        FOREIGN KEY (codigo)
        REFERENCES materiais (codigo)
);

-- Tabela Subclasse FERRAGENS, Referencia MATERIAIS
CREATE TABLE materiais_ferragens (
    codigo INT PRIMARY KEY,
    tipo_metal VARCHAR(100) NOT NULL,
    uso VARCHAR(100) NOT NULL,
    CONSTRAINT fk_material_ferragens
        FOREIGN KEY (codigo)
        REFERENCES materiais (codigo)
);

-- Tabela VENDAS, Referencia CLIENTES e FUNCIONARIOS
CREATE TABLE vendas (
    id_venda SERIAL PRIMARY KEY,
    nota_fiscal VARCHAR(50) UNIQUE NOT NULL,
    data_venda DATE NOT NULL,
    total_venda DECIMAL(10, 2) NOT NULL,
    cpf_cliente VARCHAR(14) NOT NULL,
    cpf_funcionario VARCHAR(14) NOT NULL,
    
    CONSTRAINT fk_venda_cliente
        FOREIGN KEY (cpf_cliente)
        REFERENCES clientes (cpf),
    
    CONSTRAINT fk_venda_funcionario
        FOREIGN KEY (cpf_funcionario)
        REFERENCES funcionarios (cpf)
);

-- Tabela ITENS_VENDA, Referencia VENDAS por nota_fiscal e MATERIAIS
CREATE TABLE itens_venda (
    nota_fiscal VARCHAR(50) NOT NULL,
    codigo_material INT NOT NULL,
    quantidade_vendida INT NOT NULL,
    valor_unitario DECIMAL(10, 2) NOT NULL,
    subtotal_item DECIMAL(10, 2) NOT NULL,
    
    PRIMARY KEY (nota_fiscal, codigo_material),
    
    CONSTRAINT fk_itemvenda_venda
        FOREIGN KEY (nota_fiscal)
        REFERENCES vendas (nota_fiscal),
        
    CONSTRAINT fk_itemvenda_material
        FOREIGN KEY (codigo_material)
        REFERENCES materiais (codigo)
);

SELECT *  FROM pessoas

