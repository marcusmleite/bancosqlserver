-- Criação da tabela Tempestades
CREATE TABLE Tempestades (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Data DATE NOT NULL,
    Local VARCHAR(100) NOT NULL,
    Intensidade VARCHAR(50) NOT NULL,
    Descricao VARCHAR(255)
);

-- Inserção de registros na tabela Tempestades
INSERT INTO Tempestades (Data, Local, Intensidade, Descricao)
VALUES 
('2023-01-15', 'São Paulo', 'Alta', 'Tempestade com ventos acima de 100 km/h'),
('2023-03-10', 'Rio de Janeiro', 'Média', 'Tempestade de granizo'),
('2023-05-22', 'Belo Horizonte', 'Baixa', 'Chuvas intensas com raios'),
('2023-07-30', 'Curitiba', 'Alta', 'Tempestade severa com inundações');

-- Criação da tabela Inundações
CREATE TABLE Inundações (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Data DATE NOT NULL,
    Local VARCHAR(100) NOT NULL,
    NívelÁgua DECIMAL(5,2) NOT NULL,
    Descricao VARCHAR(255)
);

-- Inserção de registros na tabela Inundações
INSERT INTO Inundações (Data, Local, NívelÁgua, Descricao)
VALUES 
('2023-02-20', 'Manaus', 4.50, 'Inundações em áreas urbanas devido à cheia do rio'),
('2023-04-05', 'Florianópolis', 3.20, 'Várias ruas alagadas após chuvas intensas'),
('2023-06-12', 'Salvador', 2.80, 'Inundações causadas por deslizamentos de terra'),
('2023-08-15', 'São Luís', 5.10, 'Desastres em áreas ribeirinhas');

-- Criação da tabela Secas
CREATE TABLE Secas (
    Id INT PRIMARY KEY IDENTITY(1,1),
    DataInicio DATE NOT NULL,
    DataFim DATE NOT NULL,
    Local VARCHAR(100) NOT NULL,
    Descricao VARCHAR(255)
);

-- Inserção de registros na tabela Secas
INSERT INTO Secas (DataInicio, DataFim, Local, Descricao)
VALUES 
('2022-01-01', '2022-04-30', 'Ceará', 'Seca severa afetando a agricultura'),
('2022-07-01', '2022-10-31', 'Bahia', 'Período de seca prolongada'),
('2023-02-01', '2023-05-31', 'Piauí', 'Baixa de nível de reservas hídricas'),
('2023-03-01', '2023-07-15', 'Rio Grande do Norte', 'Racionamento de água em várias cidades');