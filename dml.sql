
INSERT INTO EventosClimaticos (ID, TipoEvento, Estado, Ano, PessoasAfetadas, PerdaEconomicaMilhoes) VALUES
(1, 'Enchente', 'Rio de Janeiro', 2023, 15000, 320.50),
(2, 'Seca', 'Bahia', 2022, 500000, 120.00),
(3, 'Deslizamento', 'Pernambuco', 2022, 9200, 50.30),
(4, 'Tempestade', 'São Paulo', 2024, 8000, 75.00),
(5, 'Onda de calor', 'Mato Grosso do Sul', 2023, 2000, 15.75);


INSERT INTO EmissoesPorSetor (ID, Setor, EmissoesMtCO2e, Ano) VALUES
(1, 'Agropecuária', 600.00, 2023),
(2, 'Energia Elétrica', 450.00, 2023),
(3, 'Transporte Rodoviário', 210.00, 2023),
(4, 'Indústria', 300.00, 2023),
(5, 'Resíduos Sólidos', 90.00, 2023);


INSERT INTO ProgramasClimaticos (ID, NomePrograma, AreaFoco, AnoInicio, Status) VALUES
(1, 'Plano Nacional sobre Mudança do Clima', 'Mitigação e Adaptação', 2009, 'Ativo'),
(2, 'RenovaBio', 'Biocombustíveis', 2017, 'Ativo'),
(3, 'Proclima (SP)', 'Redução de Emissões Urbanas', 2015, 'Ativo'),
(4, 'ABC+ (Agricultura de Baixa Emissão de Carbono)', 'Agropecuária Sustentável', 2020, 'Ativo'),
(5, 'Estratégia Nacional REDD+', 'Uso da Terra e Florestas', 2016, 'Ativo');