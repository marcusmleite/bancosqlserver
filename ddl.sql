CREATE TABLE EventosClimaticos (
    ID INT PRIMARY KEY,
    TipoEvento VARCHAR(50),
    Estado VARCHAR(50),
    Ano INT,
    PessoasAfetadas INT,
    PerdaEconomicaMilhoes DECIMAL(10, 2)
);

-- Tabela 2: Emissões por Setor no Brasil
CREATE TABLE EmissoesPorSetor (
    ID INT PRIMARY KEY,
    Setor VARCHAR(100),
    EmissoesMtCO2e DECIMAL(10, 2),
    Ano INT
);

-- Tabela 3: Programas Brasileiros de Ação Climática
CREATE TABLE ProgramasClimaticos (
    ID INT PRIMARY KEY,
    NomePrograma VARCHAR(100),
    AreaFoco VARCHAR(100),
    AnoInicio INT,
    Status VARCHAR(20)
);
