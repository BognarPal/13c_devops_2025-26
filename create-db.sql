create database if not exists jokesdb character set utf8mb4 COLLATE utf8mb4_hungarian_ci;

use jokesdb;

SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

CREATE TABLE Category (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE Joke (
    id INT AUTO_INCREMENT PRIMARY KEY,
    text VARCHAR(2000) NOT NULL,
    categoryId INT NOT NULL,
    FOREIGN KEY (categoryId) REFERENCES Category(id)
);

insert into Category(id, name)
Values (1, 'rendőr'), (2, 'szőke nő'), (3, 'Jean'), (4, 'Móricka');

insert into Joke(CategoryId, text)
Values (1, 'Miért nem tud a rendőr vízisízni? Mert fél, hogy kilövik alóla a vizet!'),
       (1, 'Miért visz a rendőr magával homokórát a sivatagba? Hogy tudja, hány perc van még hátra!'),
       (1, 'Miért ássa el a rendőr a szolgálati fegyverét? Mert fedezékbe vonul!'),
       (1, 'Mit csinál a rendőr, ha meg szeretné nézni az időt? Elfordítja a feje fölött lévő órát.'),
       (1, 'Hogyan számol a rendőr? Egy, kettő, sok...'),
       (1, 'Miért ássa el a rendőr a tévéjét? Mert azt hallotta, hogy mélyen szántó gondolatai vannak.'),
       (1, 'Miért visz a rendőr láncfűrészt a koncertre? Mert ő szereti a vágott zenét.'),
       (1, 'Mit mond a rendőr, ha elütik? – Megállj, mert megbírságollak!'),
       (1, 'Miért nem fagy meg a rendőr télen? Mert a sapkája alá rakja a kezét.'),
       (1, 'Mit csinál a rendőr, ha túl nagy a hőség? Hívja a tűzoltókat, hogy hűtsék le a hőérzetét.');

insert into Joke(CategoryId, text)
Values (2, 'Miért nem tudja a szőke nő megcsinálni a puzzle-t? Mert az dobozra rá van írva, hogy 2-4 év, de neki 1 év is sok volt rá!'),
       (2, 'Miért visz a szőke nő létrát a bárba? Hogy feljebb jusson a piához!'),
       (2, 'Miért nem tudja a szőke nő beállítani az órát? Mert nem tudja, hol van a start menü!'),
       (2, 'Miért nem játszik a szőke nő a számítógéppel? Mert nem tudja, hogyan kapcsolja be!'),
       (2, 'Miért szőke nő a pilóta? Mert ő repíti a gépet fel és le.'),
       (2, 'Miért esik mindig le a szőke nő a bicikliről? Mert nem tudja, hogy a pedál mire való.'),
       (2, 'Miért eszi a szőke nő a levesét villával? Mert azt hitte, hogy spagetti.'),
       (2, 'Miért fúj a szőke nő buborékot? Mert azt hiszi, hogy léggömb!'),
       (2, 'Miért nem találja a szőke nő a zseblámpát? Mert bekapcsolta és megvakult.'),
       (2, 'Miért megy a szőke nő mindig a vörös lámpánál? Mert azt hitte, diszkófény.');

insert into Joke(CategoryId, text)
values (3, 'Jean, miért lebeg a hal a vízen? – Mert elengedtem, uram.'),
       (3, 'Jean, öntött vizet a pezsgőmbe? – Igen, uram, elvégre víz nélkül nincs élet!'),
       (3, 'Jean, kapcsolja fel a villanyt! – Igenis, uram, már el is intéztem: itt az öngyújtóm.'),
       (3, 'Jean, miért horgásznak a halak? – Mert fogni szeretnének valamit, uram.'),
       (3, 'Jean, hozza a teámat! – Igen, uram, már fel is forrt a víz.'),
       (3, 'Jean, miért locsolta le a kávét? – Mert azt hittem, forró, uram.'),
       (3, 'Jean, miért nem főz ma? – Mert elfogyott a recept, uram.'),
       (3, 'Jean, miért mosolyog, mikor csukva van a szeme? – Mert álmodom, uram.'),
       (3, 'Jean, mennyi az idő? – Pontosan annyi, amennyi kell, uram.'),
       (3, 'Jean, mit keres a tányéron? – Az ételt, uram, amit meg kellene főzni.');

insert into Joke(CategoryId, text)
values (4, 'Móricka megkérdezi az apukáját: – Apu, mi az, hogy tehetség? – Hát fiam, az, hogy te apádra ütöttél.'),
       (4, 'A tanárnő kérdezi Mórickától: – Móricka, miért vagy állandóan feledékeny? – Nem tudom, tanárnő, mindig elfelejtem!'),
       (4, 'Móricka a tanárnak: – Tanár úr, az igaz, hogy a Föld forog? – Igen, Móricka. – Akkor miért nem esünk le róla?'),
       (4, 'Móricka kérdi a tanítónőt: – Tanítónéni, miért kövér a Föld? – Mert tele van emberekkel.'),
       (4, 'Móricka hazamegy az iskolából: – Anya, kaptam egy ötöst és egy egyest! – Örülök, kisfiam, de miért? – Az ötös a matekban van, az egyes a viselkedésért.'),
       (4, 'Móricka hazamegy: – Anya, a tanárnő egy zseni. – Miért gondolod? – Mert mindent tud, amit én nem.'),
       (4, 'Móricka megkérdezi az anyját: – Anyu, a Föld tényleg kerek? – Igen, kisfiam. – Akkor miért nem forog körbe a nap?'),
       (4, 'Móricka az apjának: – Apu, tudod, mi az abszolút lustaság? – Amikor nem csinálsz semmit, fiam.'),
       (4, 'Móricka kérdi a tanítót: – Tanár bácsi, mit jelent a tehetség? – Az, hogy valaki nagyon ügyes valamiben, Móricka.'),
       (4, 'Móricka megkérdezi a tanítónőt: – Tanárnő, miért olyan nehéz a matek? – Mert nem gyakoroltál eleget, Móricka.');
