create table mundo_pokemon;

Use mundo_pokemon;

create table Treinador(
	pk_id_treinador int auto_increment primary key not null,
    nome_treinador varchar(50) not null,
    data_nasc_treinador date not null,
    regiao_treinador enum('Kantō', 'Kansai', 'Kyushu', 'Hokkaido', 'Nova York', 'França', 'Havaí', 'Reino Unido') not null,
    insignia_treinador varchar(50)
);

create table Pokemon(
	pk_id_pokemon int auto_increment primary key not null,
    status_pokemon enum('bem', 'mal') not null,
    nome_pokemon varchar(50) not null,
    experiencia_pokemon float not null,
    geracao_pokemon int not null,
    tipos_pokemon varchar(20) not null,
    fk_id_treinador int not null,
    foreign key (fk_id_treinador) references Treinador(pk_id_treinador),
    nivel_pokemon int not null,
    selvagem enum('sim', 'não') not null,
    hp_pokemon int not null,
    ataques_pokemon int not null,
    ataques_especial_pokemon int not null,
    defesa_pokemon int not null,
    defesa_especial_pokemon int not null,
    agilidade_pokemon int not null
);

create table Pokedex(
    pk_id_pokedex int auto_increment primary key not null,
    entradas_registradas date not null,
    saidas_registradas date not null,
    fk_id_treinador int not null,
    fk_id_pokemon int not null,
    foreign key (fk_id_treinador) references Treinador(pk_id_treinador),
    foreign key (fk_id_pokemon) references Pokemon(pk_id_pokemon)
);

create table PC_Box(
	pk_id_PC int not null primary key auto_increment,
    fk_id_treinador int not null,
    foreign key(fk_id_treinador) references Treinador(pk_id_treinador),
	capacidade_pc int not null,
    localizacao_pc varchar(50)
);

create table Evolucao(
    pk_id_evolucao int not null primary key auto_increment,
    fk_id_pokemon int not null,
    foreign key(fk_id_pokemon) references pokemon(pk_id_pokemon),
    pokemon_evolucao varchar(50) not null,
    nivel_necessario_evolucao int not null,
    item_necessario_evolucao varchar(25) not null,
    condicao_evolucao varchar(100) not null
);

create table Batalha(
	pk_id_batalha int auto_increment primary key not null,
    local_batalha varchar(100) not null,
    data_batalha date not null,
    resultado_batalha enum('vitoria', 'empate', 'derrota')
);

create table Desafio(
	
    pk_id_desafio int auto_increment primary key not null,
    fk_id_treinador1 int not null,
    foreign key (fk_id_treinador1) references Treinador(pk_id_treinador),
	fk_id_treinador2 int not null,
    foreign key (fk_id_treinador2) references Treinador(pk_id_treinador),
    id_vencedor int not null,
    foreign key (id_vencedor) references Treinador(pk_id_treinador)
);

describe treinador;

Select * from Treinador;

insert into treinador(nome_treinador, data_nasc_treinador, regiao_treinador, insignia_treinador)
values ('Ash Ketchum', '2000-05-22', 'Kantō',       'Earth Badge'),
('Misty Waterflower',  '1999-08-15', 'Kantō',       'Cascade Badge'),
('Brock Harrison',     '1998-07-30', 'Kantō',       'Boulder Badge'),
('Whitney Gold',       '2001-02-09', 'Kansai',      'Plain Badge'),
('Flannery Moore',     '1997-11-10', 'Kyushu',      'Heat Badge'),
('Candice Snow',       '1996-12-21', 'Hokkaido',    'Icicle Badge'),
('Elesa Sparks',       '2000-04-19', 'Nova York',   'Bolt Badge'),
('Grant Stone',        '1995-09-04', 'França',      'Cliff Badge'),
('Kiawe Blaze',        '2002-01-12', 'Havaí',       'Fightinium Z'),
('Raihan Storm',       '1998-10-05', 'Reino Unido', 'Dragon Badge');


describe pokemon;

Select * from pokemon;

insert into pokemon(status_pokemon, nome_pokemon, experiencia_pokemon, geracao_pokemon, tipos_pokemon, fk_id_treinador,
nivel_pokemon, selvagem, hp_pokemon, ataques_pokemon, ataques_especial_pokemon, defesa_pokemon, defesa_especial_pokemon,
agilidade_pokemon) 
values('bem','Pikachu', 1250.0, 1, 'Elétrico', 1, 25, 'não', 35, 55, 50, 40, 50, 90),
('bem','Charizard',   2400.0, 1, 'Fogo',     1, 48, 'não',  78,  84, 109,  78,  85, 100),
('bem','Bulbasaur',    900.0, 1, 'Grama',    1, 18, 'não',  45,  49,  65,  49,  65,  45),
('bem','Squirtle',     950.0, 1, 'Água',     1, 20, 'não',  44,  48,  50,  65,  64,  43),
('bem','Pidgeot',     1700.0, 1, 'Voador',   1, 36, 'não',  83,  80,  70,  75,  70, 101),

('bem','Starmie', 1680.5, 1, 'Água', 2, 36, 'não', 60, 75, 100, 85, 85, 115),
('bem','Gyarados',    2200.0, 1, 'Água',     2, 42, 'não',  95, 125,  60,  79, 100,  81),
('bem','Psyduck',      800.0, 1, 'Água',     2, 16, 'não',  50,  52,  65,  48,  50,  55),
('bem','Seaking',     1350.0, 1, 'Água',     2, 28, 'não',  80,  92,  65,  65,  80,  68),
('bem','Lapras',      2300.0, 1, 'Água',     2, 44, 'não', 130,  85,  85,  80,  95,  60),

('bem','Onix', 990.0, 1, 'Pedra', 3, 22, 'não', 35, 45, 30, 160, 45, 70),
('bem','Geodude',      700.0, 1, 'Pedra',    3, 14, 'não',  40,  80,  30, 100,  30,  20),
('bem','Graveler',    1200.0, 1, 'Pedra',    3, 26, 'não',  55,  95,  45, 115,  45,  35),
('bem','Kabutops',    1850.0, 1, 'Pedra',    3, 34, 'não',  60, 115,  65, 105,  70,  80),
('bem','Rhyhorn',     1400.0, 1, 'Pedra',    3, 29, 'não',  80,  85,  30,  95,  30,  25),

('bem','Miltank', 2100.0, 2, 'Normal', 4, 40, 'não', 95, 80, 40, 105, 70, 100),
('bem','Clefairy',    1000.0, 1, 'Normal',   4, 20, 'não',  70,  45,  60,  48,  65,  35),
('bem','Tauros',      1800.0, 1, 'Normal',   4, 38, 'não',  75, 100,  40,  95,  70, 110),
('bem','Snubbull',     750.0, 2, 'Normal',   4, 15, 'não',  60,  80,  40,  50,  40,  30),
('bem','Furret',      1200.0, 2, 'Normal',   4, 26, 'não',  85,  76,  45,  64,  55,  90),

('bem','Torkoal', 1875.0, 3, 'Fogo', 5, 38, 'não', 70, 85, 85, 140, 70, 20),
('bem','Numel',        680.0, 3, 'Fogo',     5, 14, 'não',  60,  60,  65,  40,  45,  35),
('bem','Camerupt',    1650.0, 3, 'Fogo',     5, 32, 'não',  70, 100, 105,  70,  75,  40),
('bem','Slugma',       620.0, 2, 'Fogo',     5, 13, 'não',  40,  40,  70,  40,  40,  20),
('bem','Magcargo',    1300.0, 2, 'Fogo',     5, 27, 'não',  60,  50,  90, 120,  80,  30),

('bem','Abomasnow', 2300.0, 4, 'Gelo', 6, 44, 'não', 90, 92, 92, 75, 85, 60),
('bem','Abomasnow',   2300.0, 4, 'Gelo',     6, 44, 'não',  90,  92,  92,  75,  85,  60),
('bem','Snover',       700.0, 4, 'Gelo',     6, 16, 'não',  60,  62,  62,  50,  60,  40),
('bem','Froslass',    1750.0, 4, 'Gelo',     6, 34, 'não',  70,  80,  80,  70,  70, 110),
('bem','Glalie',      1600.0, 3, 'Gelo',     6, 31, 'não',  80,  80,  80,  80,  80,  80),
('bem','Weavile',     2100.0, 4, 'Gelo',     6, 42, 'não',  70, 120,  45,  65,  85, 125),

('bem','Zebstrika', 1995.5, 5, 'Elétrico', 7, 39, 'não', 75, 100, 80, 63, 63, 116),
('bem','Emolga',       980.0, 5, 'Elétrico', 7, 20, 'não',  55,  75,  75,  60,  60, 103),
('bem','Eelektross',  2200.0, 5, 'Elétrico', 7, 44, 'não',  85, 115, 105,  80,  80,  50),
('bem','Jolteon',     1900.0, 1, 'Elétrico', 7, 36, 'não',  65,  65, 110,  60,  95, 130),
('bem','Luxray',      1850.0, 4, 'Elétrico', 7, 35, 'não',  80, 120,  95,  79,  79,  70),

('bem','Tyrantrum', 2450.0, 6, 'Rocha', 8, 46, 'não', 82, 121, 69, 119, 59, 71),
('bem','Amaura',       900.0, 6, 'Rocha',    8, 18, 'não',  77,  59,  67,  50,  63,  46),
('bem','Aurorus',     2000.0, 6, 'Rocha',    8, 40, 'não', 123,  77,  99,  72,  92,  58),
('bem','Binacle',      820.0, 6, 'Rocha',    8, 17, 'não',  42,  52,  39,  67,  56,  50),
('bem','Barbaracle',  1750.0, 6, 'Rocha',    8, 33, 'não',  72, 105,  54, 115,  86,  68),

('bem','Arcanine', 2200.0, 1, 'Fogo', 9, 42, 'não', 90, 110, 100, 80, 80, 95),
('bem','Marowak (Alola)',1600.0,7,'Fogo',    9, 32, 'não',  60,  80,  50, 110,  80,  45),
('bem','Turtonator',  2100.0, 7, 'Fogo',     9, 40, 'não',  60,  78,  91, 135,  85,  36),
('bem','Salazzle',    1950.0, 7, 'Fogo',     9, 38, 'não',  68,  64, 110,  60,  60, 117),
('bem','Talonflame',  2000.0, 6, 'Fogo',     9, 39, 'não',  78,  81,  74,  71,  69, 126),

('bem','Garchomp', 2600.0, 4, 'Dragão', 10, 50, 'não', 108, 130, 80, 95, 85, 102),
('bem','Duraludon',   2300.0, 8, 'Dragão',  10, 45, 'não',  70,  95, 120, 115,  50,  85),
('bem','Flygon',      2000.0, 3, 'Dragão',  10, 40, 'não',  80, 100,  80,  80,  80, 100),
('bem','Goodra',      2400.0, 6, 'Dragão',  10, 47, 'não',  90, 100, 110,  70, 150,  80),
('bem','Haxorus',     2350.0, 5, 'Dragão',  10, 46, 'não',  76, 147,  60,  90,  70,  97);

set foreign_key_checks = 0; /*permite d a valdiação de chave estrangeira*/
truncate table Pokemon; /*reinicia toda a tabela, como se estivesse no 0*/
set foreign_key_checks = 1; /*permite reativar a valdiação de chave estrangeira*/

describe pc_box;

select * from pokedex;

alter table pokedex
CHANGE entradas_registradas data_registro date;

alter table pokedex
drop column saidas_registradas ;

alter table pokedex
drop column pk_id_pokedex;

insert into pokedex(entradas_registradas, saidas_registradas, fk_id_treinador, fk_id_pokemon)
 values
('2025-11-01', 1, 1),
('2025-11-01', 1, 2),
('2025-11-01', 1, 3),
('2025-11-01', 1, 4),
('2025-11-01', 1, 5),

('2025-11-01', 2, 6),
('2025-11-01', 2, 7),
('2025-11-01', 2, 8),
('2025-11-01', 2, 9),
('2025-11-01', 2, 10),

('2025-11-01', 3, 11),
('2025-11-01', 3, 12),
('2025-11-01', 3, 13),
('2025-11-01', 3, 14),
('2025-11-01', 3, 15),

('2025-11-01', 4, 16),
('2025-11-01', 4, 17),
('2025-11-01', 4, 18),
('2025-11-01', 4, 19),
('2025-11-01', 4, 20),

('2025-11-01', 5, 21),
('2025-11-01', 5, 22),
('2025-11-01', 5, 23),
('2025-11-01', 5, 24),
('2025-11-01', 5, 25),

('2025-11-01' , 6, 26),
('2025-11-01', 6, 27),
('2025-11-01', 6, 28),
('2025-11-01', 6, 29),
('2025-11-01', 6, 30),

('2025-11-01', 7, 32),
('2025-11-01', 7, 33),
('2025-11-01', 7, 34),
('2025-11-01', 7, 35),
('2025-11-01', 7, 36),

('2025-11-01', 8, 37),
('2025-11-01', 8, 38),
('2025-11-01', 8, 39),
('2025-11-01', 8, 40),
('2025-11-01', 8, 41),

('2025-11-01', 9, 42),
('2025-11-01', 9, 43),
('2025-11-01', 9, 44),
('2025-11-01', 9, 45),
('2025-11-01', 9, 46),

('2025-11-01', 10, 47),
('2025-11-01', 10, 48),
('2025-11-01', 10, 49),
('2025-11-01', 10, 50),
('2025-11-01', 10, 51);
 
alter table pc_box
 add column data_entrada date;
 
 alter table pc_box
 add column data_saida date;
 
 describe pc_box;
 
 select * from pc_box;
 
 describe pc_box;
 
set foreign_key_checks = 1;
truncate pc_box;
 
 ALTER TABLE pc_box
ADD COLUMN fk_id_pokemon INT,
ADD CONSTRAINT fk_pcbox_pokemon
FOREIGN KEY (fk_id_pokemon)
REFERENCES pokemon(pk_id_pokemon);

insert into pc_box(fk_id_treinador, capacidade_pc, localizacao_pc, data_entrada, data_saida, fk_id_pokemon)
 values
(1, 30, 'Centro Pokémon - Kantō', '2025-11-01', '2025-11-03', 1),
(1, 30, 'Centro Pokémon - Kantō', '2025-11-01', '2025-11-05', 2),
(1, 30, 'Centro Pokémon - Kantō', '2025-11-01', NULL, 3),
(1, 30, 'Centro Pokémon - Kantō', '2025-11-01', NULL, 4),
(1, 30, 'Centro Pokémon - Kantō', '2025-11-01', NULL, 5),

(2, 30, 'Centro Pokémon - Kantō', '2025-11-01', '2025-11-02', 6),
(2, 30, 'Centro Pokémon - Kantō', '2025-11-01', NULL, 7),
(2, 30, 'Centro Pokémon - Kantō', '2025-11-01', '2025-11-04', 8),
(2, 30, 'Centro Pokémon - Kantō', '2025-11-01', NULL, 9),
(2, 30, 'Centro Pokémon - Kantō', '2025-11-01', NULL, 10),

(3, 30, 'Centro Pokémon - Kantō', '2025-11-01', '2025-11-03', 11),
(3, 30, 'Centro Pokémon - Kantō', '2025-11-01', NULL, 12),
(3, 30, 'Centro Pokémon - Kantō', '2025-11-01', '2025-11-06', 13),
(3, 30, 'Centro Pokémon - Kantō', '2025-11-01', NULL, 14),
(3, 30, 'Centro Pokémon - Kantō', '2025-11-01', NULL, 15),

(4, 30, 'Centro Pokémon - Kansai', '2025-11-01', '2025-11-03', 16),
(4, 30, 'Centro Pokémon - Kansai', '2025-11-01', NULL, 17),
(4, 30, 'Centro Pokémon - Kansai', '2025-11-01', '2025-11-05', 18),
(4, 30, 'Centro Pokémon - Kansai', '2025-11-01', NULL, 19),
(4, 30, 'Centro Pokémon - Kansai', '2025-11-01', NULL, 20),

(5, 30, 'Centro Pokémon - Kyushu', '2025-11-01', NULL, 21),
(5, 30, 'Centro Pokémon - Kyushu', '2025-11-01', '2025-11-03', 22),
(5, 30, 'Centro Pokémon - Kyushu', '2025-11-01', NULL, 23),
(5, 30, 'Centro Pokémon - Kyushu', '2025-11-01', '2025-11-04', 24),
(5, 30, 'Centro Pokémon - Kyushu', '2025-11-01', NULL, 25),

(6, 30, 'Centro Pokémon - Hokkaido', '2025-11-01', '2025-11-03', 26),
(6, 30, 'Centro Pokémon - Hokkaido', '2025-11-01', NULL, 27),
(6, 30, 'Centro Pokémon - Hokkaido', '2025-11-01', '2025-11-05', 28),
(6, 30, 'Centro Pokémon - Hokkaido', '2025-11-01', NULL, 29),
(6, 30, 'Centro Pokémon - Hokkaido', '2025-11-01', NULL, 30),

(7, 30, 'Centro Pokémon - Nova York', '2025-11-01', '2025-11-02', 32),
(7, 30, 'Centro Pokémon - Nova York', '2025-11-01', NULL, 33),
(7, 30, 'Centro Pokémon - Nova York', '2025-11-01', NULL, 34),
(7, 30, 'Centro Pokémon - Nova York', '2025-11-01', '2025-11-06', 35),
(7, 30, 'Centro Pokémon - Nova York', '2025-11-01', NULL, 36),

(8, 30, 'Centro Pokémon - França', '2025-11-01', '2025-11-02', 37),
(8, 30, 'Centro Pokémon - França', '2025-11-01', '2025-11-05', 38),
(8, 30, 'Centro Pokémon - França', '2025-11-01', NULL, 39),
(8, 30, 'Centro Pokémon - França', '2025-11-01', NULL, 40),
(8, 30, 'Centro Pokémon - França', '2025-11-01', NULL, 41),

(9, 30, 'Centro Pokémon - Havaí', '2025-11-01', '2025-11-03', 42),
(9, 30, 'Centro Pokémon - Havaí', '2025-11-01', NULL, 43),
(9, 30, 'Centro Pokémon - Havaí', '2025-11-01', NULL, 44),
(9, 30, 'Centro Pokémon - Havaí', '2025-11-01', '2025-11-05', 45),
(9, 30, 'Centro Pokémon - Havaí', '2025-11-01', NULL, 46),

(10, 30, 'Centro Pokémon - Reino Unido', '2025-11-01', NULL, 47),
(10, 30, 'Centro Pokémon - Reino Unido', '2025-11-01', '2025-11-03', 48),
(10, 30, 'Centro Pokémon - Reino Unido', '2025-11-01', NULL, 49),
(10, 30, 'Centro Pokémon - Reino Unido', '2025-11-01', '2025-11-04', 50),
(10, 30, 'Centro Pokémon - Reino Unido', '2025-11-01', NULL, 51);

describe evolucao;

select * from pokemon;

insert into evolucao(fk_id_pokemon, pokemon_evolucao, nivel_necessario_evolucao, item_necessario_evolucao, condicao_evolucao)
values(1,  'Raichu',          0,  'Pedra do Trovão','Usar item'),
(3,  'Ivysaur',        16,  '—','Subir de nível'),
(4,  'Wartortle',      16,  '—','Subir de nível'),
(8,  'Golduck',        33,  '—','Subir de nível'),
(11, 'Steelix',         0,  'Revestimento Metálico','Troca segurando item'),
(12, 'Graveler',       25,  '—','Subir de nível'),
(13, 'Golem',           0,  '—','Troca'),
(15, 'Rhydon',         42,  '—','Subir de nível'),
(17, 'Clefable',        0,  'Pedra da Lua','Usar item'),
(19, 'Granbull',       23,  '—','Subir de nível'),
(22, 'Camerupt',       33,  '—','Subir de nível'),
(24, 'Magcargo',       38,  '—','Subir de nível'),
(28, 'Abomasnow',      40,  '—','Subir de nível'),
(38, 'Aurorus',        39,  '—','Subir de nível (à noite)'),
(40, 'Barbaracle',     39,  '—','Subir de nível'),
(48, 'Archaludon',      0,  'Liga Metálica','Usar item');

describe batalha;

INSERT INTO batalha (local_batalha, data_batalha, resultado_batalha)
VALUES
('Arena de Pewter - Kantō', '2025-10-01', 'vitoria'),
('Ginásio de Cerulean - Kantō', '2025-10-03', 'derrota'),
('Torre Pokémon - Lavender', '2025-10-04', 'empate'),
('Centro Pokémon - Kansai', '2025-10-05', 'vitoria'),
('Ginásio de Mauville - Kyushu', '2025-10-06', 'derrota'),
('Caverna de Gelo - Hokkaido', '2025-10-07', 'vitoria'),
('Estádio de Nimbasa - Nova York', '2025-10-08', 'empate'),
('Torre Prisma - França', '2025-10-09', 'vitoria'),
('Vulcão Wela - Havaí', '2025-10-10', 'vitoria'),
('Arena Hammerlocke - Reino Unido', '2025-10-11', 'derrota'),
('Torre Celadon - Kantō', '2025-10-12', 'empate'),
('Ginásio Saffron - Kantō', '2025-10-14', 'vitoria'),
('Parque Nacional - Kansai', '2025-10-15', 'vitoria'),
('Rota 120 - Kyushu', '2025-10-17', 'derrota'),
('Neve Eterna - Hokkaido', '2025-10-18', 'empate'),
('Festival Elétrico - Nova York', '2025-10-19', 'vitoria'),
('Castelo Lumiose - França', '2025-10-20', 'vitoria'),
('Praia Akala - Havaí', '2025-10-22', 'derrota'),
('Arena Dragon - Reino Unido', '2025-10-23', 'vitoria'),
('Liga Pokémon Mundial - Kalos', '2025-10-25', 'empate');

describe desafio;

INSERT INTO desafio (fk_id_treinador1, fk_id_treinador2, id_vencedor)
VALUES
-- 1ª rodada
(1, 2, 1),  -- Ash venceu Misty
(3, 4, 4),  -- Whitney venceu Brock
(5, 6, 5),  -- Flannery venceu Candice
(7, 8, 7),  -- Elesa venceu Grant
(9, 10, 9), -- Kiawe venceu Raihan

-- 2ª rodada
(1, 4, 1),  -- Ash venceu Whitney
(5, 7, 7),  -- Elesa venceu Flannery
(9, 1, 1),  -- Ash venceu Kiawe
(7, 9, 7),  -- Elesa venceu Kiawe (revanche)
(1, 7, 1),  -- Final: Ash venceu Elesa
(2, 3, 3),  -- Brock venceu Misty
(6, 8, 8),  -- Grant venceu Candice
(4, 10, 10),-- Raihan venceu Whitney
(5, 2, 2),  -- Misty venceu Flannery
(9, 6, 9);  -- Kiawe venceu Candice

describe batalha;

