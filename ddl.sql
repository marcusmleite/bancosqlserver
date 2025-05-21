-- Tabela 1: Eventos Climáticos Extremos no Brasil
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name = 'EventosClimaticos' AND xtype = 'U')
BEGIN
    CREATE TABLE EventosClimaticos (
        ID INT PRIMARY KEY,
        TipoEvento VARCHAR(50),
        Estado VARCHAR(50),
        Ano INT,
        PessoasAfetadas INT,
        PerdaEconomicaMilhoes DECIMAL(10, 2)
    );
END;

-- Tabela 2: Emissões por Setor no Brasil
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name = 'EmissoesPorSetor' AND xtype = 'U')
BEGIN
    CREATE TABLE EmissoesPorSetor (
        ID INT PRIMARY KEY,
        Setor VARCHAR(100),
        EmissoesMtCO2e DECIMAL(10, 2),
        Ano INT
    );
END;

-- Tabela 3: Programas Brasileiros de Ação Climática
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name = 'ProgramasClimaticos' AND xtype = 'U')
BEGIN
    CREATE TABLE ProgramasClimaticos (
        ID INT PRIMARY KEY,
        NomePrograma VARCHAR(100),
        AreaFoco VARCHAR(100),
        AnoInicio INT,
        Status VARCHAR(20)
    );
END;
