/*CREATE TABLE IF NOT EXISTS games( --- Used this format as oppose to Rays' because it looks cleaner ---
	gameID INTEGER PRIMARY KEY,
	title TEXT NOT NULL,
	developer TEXT,
	publisher TEXT,
	release_date TEXT,
	genres TEXT,
	platforms TEXT,
	description TEXT,
	cover_image TEXT,
	rating REAL,
);*/

--inserting the top 52 games from backloggd + my own one--
INSERT INTO games (gameID, title, developer, release_date, genres, platforms, description, cover_image, rating) VALUES
(1,'Grand Theft Auto V','Rockstar North','Rockstar Games','2013-09-17','Action,Open World','PC,PS4,PS5,Xbox','Massive open world crime game set in Los Santos','/images/gta5.png',4.8);
INSERT INTO games VALUES
(2,'Minecraft','Mojang Studios','2011-11-18',  'Sandbox,Survival','PC,Switch,PlayStation,Xbox','A block building survival sandbox with endless creativity.','/images/minecraft.jpg',4.7);
INSERT INTO games VALUES
(3,'The Legend of Zelda: Breath of the Wild' ,'Nintendo', '2017-03-03','Adventure,Open world','Switch','A vast open world reimagining of the Zelda formula','/images/botw.jpg',4.9);
INSERT INTO games VALUES
(4,'Portal 2','Valve','2011-04-19','Puzzle,FPS','PC,PS3,Xbox 360','A physics based portal puzzle adventure with co op','/images/portal2.jpg',4.9);
INSERT INTO games VALUES
(5,'Elden Ring','FromSoftware','2022-02-25','Action RPG,Open World','PC,PS5,Xbox','A vast open world soulslike with deep exploration.','/images/eldenring.jpg',4.8);
INSERT INTO games VALUES
(6,'Portal','Valve','2007-10-10','Puzzle,FPS','Pc,PS3,Xbox 360', 'A groundbreaking portal gun puzzle game.' ,'/images/portal1.jpg',4.7);
INSERT INTO games VALUES
(7,'Red Dead Redemption 2','Rockstar Studios','2018-10-26','Action,Open World','PC,PS4,Xbox', 'A cinematic western epic set in 1899 America.','/images/rdr2.jpg',4.9);
INSERT INTO games VALUES
(8,'Hollow Knight','Team Cherry','2017-02-24','Metroidvania,Action','PC,Switch,PS4,Xbox', 'A hand drawn metroidvania with challenging combat','/images/hollowknight.jpg',4.8);
INSERT INTO games VALUES
(9,'God of War (2018)','Santa Monica Studio','2018-04-20',  'Action,Adventure','PS4,PC',   'A father son journey through Norse mythology.',   '/images/gow2018.jpg',4.8);
INSERT INTO games VALUES
(10,'Undertale','Toby Fox',  '2015-09-15', 'RPG,Indie','PC,Switch,PS4','An RPG where choices matter and combat can be avoided.' ,'/images/undertale.jpg',4.6);
INSERT INTO games VALUES
(11,'Hades','Supergiant Games','2020-09-17', 'Rogue lite,Action','PC,Switch,PS5',  'A fast rogue lite escape from the underworld.' , '/images/hades.jpg',4.7);
INSERT INTO games VALUES
(12,'Stardew Valley','ConcernedApe' ,'2016-02-26',  'Simulation,RPG','PC,Switch,Mobile' , 'A farming RPG with mining, relationships and crafting.','/images/stardew.jpg',4.7);
INSERT INTO games VALUES
(13,'Among Us','Innersloth','2018-06-15' ,'Party,Multiplayer',  'PC,Mobile,Switch','Social deduction game of imposters and teamwork','/images/amongus.jpg',3.9);
INSERT INTO games VALUES
(14,'Marvels Spider-Man','Insomniac Games',  '2018-09-07', 'Action,Open World' , 'PS4,PC','Swing through New York as SpiderMan','/images/spiderman.jpg',4.6);
INSERT INTO games VALUES
(15,'Super Mario Odyssey','Nintendo', '2017-10-27', 'Platformer,Adventure','Switch','A creative 3D Mario platformer across many kingdoms','/images/odyssey.jpg',4.8);
INSERT INTO games VALUES
(16,'Cyberpunk 2077','CD Projekt Red','2020-12-10', 'RPG,Open World','PC,PS5,Xbox', 'A futuristic open world RPG set in Night City.',  '/images/cyberpunk.jpg',4.0);
INSERT INTO games VALUES
(17,'Super Smash Bros. Ultimate','Nintendo','2018-12-07','Fighting,Party',  'Switch','A massive crossover fighting game.','/images/ssbu.jpg',4.6);
INSERT INTO games VALUES
(18,'The Elder Scrolls V: Skyrim','Bethesda','2011-11-11', 'RPG,Open World','PC,PS,Switch','A huge fantasy RPG full of dragons and exploration' ,  '/images/skyrim.jpg',4.5);
INSERT INTO games VALUES
(19,'Celeste','Maddy Makes Games',  '2018-01-25','Platformer,Indie', 'PC,Switch,PS4,Xbox' ,'A difficult platformer about climbing a mountain.','/images/celeste.jpg',4.7);
INSERT INTO games VALUES
(20,'Dark Souls III','FromSoftware','2016-04-12','Action RPG','PC,PS4,Xbox','A challenging soulslike with fast combat.',  '/images/ds3.jpg',4.6);
INSERT INTO games VALUES
(21,'Fortnite','Epic Games','2017-07-21','Shooter,Battle Royale','PC,PS5,Xbox,Mobile','Build, battle, and survive in a huge online arena.','/images/fortnite.jpg',4.1);
INSERT INTO games VALUES
(22,'Resident Evil 2 (Remake)','Capcom','2019-01-25','Horror,Action','PC,PS4,Xbox','A modern remake of the survival horror classic.', '/images/re2.jpg',4.5);
INSERT INTO games VALUES
(23,'Mario Kart 8 Deluxe','Nintendo','2017-04-28','Racing,Party','Switch','Fast paced kart racing with iconic characters','/images/mk8d.jpg',4.7);
INSERT INTO games VALUES
(24,'Terraria','Re-Logic','2011-05-16','Sandbox,Adventure','PC,Console,Mobile', 'A 2D sandbox adventure full of bosses and crafting', '/images/terraria.jpg',4.6);
INSERT INTO games VALUES
(25,'Cuphead','Studio MDHR','2017-09-29','Platformer,Run-and-Gun' ,'PC,Switch,PS4','A handdrawn boss rush platformer', '/images/cuphead.jpg',4.5);
INSERT INTO games VALUES
(26,'The Witcher 3: Wild Hunt','CD Projekt Red','2015-05-19','RPG,Open World','PC,PS4,Xbox,Switch', 'A story rich RPG following Geralt of Rivia.', '/images/witcher3.jpg',4.9);
INSERT INTO games VALUES
(27,'Grand Theft Auto: San Andreas','Rockstar North','2004-10-26','Action,Open World','PC,PS4,Mobile','A classic open world crime adventure.','/images/gta_sa.jpg',4.6);
INSERT INTO games VALUES
(28,'Left 4 Dead 2','Valve','2009-11-17','Shooter,Co-op','PC', 'A cooperative zombie survival shooter.','/images/l4d2.jpg',4.5);
INSERT INTO games VALUES
(29,'The Last of Us','Naughty Dog','2013-06-14','Action,Story', 'PS3,PS4,PC','A narrative driven post apocalyptic journey.','/images/tlou.jpg',4.8);
INSERT INTO games VALUES
(30,'Rocket League','Psyonix','2015-07-07','Sports,Action' ,'PC,PS4,Xbox,Switch','Car soccer with physics based gameplay.','/images/rocketleague.jpg',4.4);
INSERT INTO games VALUES
(31,'DOOM (2016)','id Software','2016-05-13','Shooter,Action','PC,PS4,Xbox,Switch','A fast paced reimagining of DOOM.','/images/doom2016.jpg',4.6);
INSERT INTO games VALUES
(32,'Batman: Arkham Knight','Rocksteady Studios','2015-06-23','Action,Adventure','PC,PS4,Xbox','The final game in the Arkham trilogy.','/images/arkhamknight.jpg',4.3);
INSERT INTO games VALUES
(33,'Overwatch','Blizzard Entertainment','2016-05-24','Shooter,Multiplayer','PC,PS4,Xbox,Switch','A hero based team shooter with objective gameplay.','/images/overwatch.jpg',4.3);
INSERT INTO games VALUES
(34,'Super Mario Galaxy','Nintendo','2007-11-01','Platformer,Adventure','Wii,Switch','A space themed 3D platformer with creative gravity mechanics.','/images/mariogalaxy.jpg',4.9);

INSERT INTO games VALUES
(35,'Star Wars Jedi: Fallen Order','Respawn Entertainment','2019-11-15','Action,Adventure','PC,PS4,PS5,Xbox','A singleplayer Star Wars story following Jedi Cal Kestis.','/images/jedi_fallen_order.jpg',4.4);
INSERT INTO games VALUES
(36,'Animal Crossing: New Horizons','Nintendo','2020-03-20','Simulation,Relaxation','Switch','A life simulation game about building your own island community.','/images/acnh.jpg',4.6);
INSERT INTO games VALUES
(37,'Super Mario 64','Nintendo','1996-06-23', 'Platformer,Adventure', 'N64,Switch','A groundbreaking 3D platformer that defined a generation.','/images/mario64.jpg',4.8);
INSERT INTO games VALUES
(38,'Fall Guys','Mediatonic','2020-08-04','Party,Multiplayer','PC,PS4,Switch,Xbox','A chaotic party royale full of physics based minigames.','/images/fallguys.jpg',4.0);
INSERT INTO games VALUES
(40,'Bloodborne','FromSoftware','2015-03-24','Action RPG','PS4','A gothic soulslike known for aggressive combat and atmosphere.', '/images/bloodborne.jpg',4.9);
INSERT INTO games VALUES
(41,'Marvel''s Spider-Man: Miles Morales','Insomniac Games', '2020-11-12','Action,Open World','PS5,PS4,PC', 'A standalone Spider Man adventure starring Miles Morales.','/images/spiderman_mm.jpg',4.5);
INSERT INTO games VALUES
(42,'Mario Kart Wii','Nintendo','2008-04-10','Racing,Party', 'Wii','One of the most iconic and fun kart racers ever made.', '/images/mkwii.jpg',4.6);
INSERT INTO games VALUES
(43,'Fallout 4','Bethesda Game Studios', '2015-11-10','RPG,Open World','PC,PS4,Xbox', 'A postapocalyptic RPG set in the ruins of Boston.', '/images/fallout4.jpg',4.2);
INSERT INTO games VALUES
(44,'Wii Sports','Nintendo','2006-11-19', 'Sports,Party','Wii','A motion controlled sports game bundled with the Wii.','/images/wiisports.jpg',4.5);
INSERT INTO games VALUES
(45,'Batman: Arkham Asylum','Rocksteady Studios','2009-08-25', 'Action,Adventure','PC,PS3,PS4,Xbox', 'The awardwinning start of the Arkham series.','/images/arkhamasylum.jpg',4.7);
INSERT INTO games VALUES
(46,'Far Cry 3','Ubisoft Montreal', '2012-11-29','Shooter,Open World','PC,PS3,PS4,Xbox', 'A tropical open-world shooter featuring the villain Vaas.','/images/farcry3.jpg',4.4);
INSERT INTO games VALUES
(47,'BioShock Infinite','Irrational Games',  '2013-03-26','Shooter,Story', 'PC,PS3,PS4,Xbox','A storydriven shooter set in the flying city of Columbia.','/images/bioshock_infinite.jpg',4.7);
INSERT INTO games VALUES
(48,'Tomb Raider (2013)','Crystal Dynamics','2013-03-05','Action,Adventure','PC,PS4,Xbox',  'A gritty reboot of Lara Crofts origin story.','/images/tombraider2013.jpg',4.5);
INSERT INTO games VALUES
(49,'Borderlands 2','Gearbox Software','2012-09-18','Shooter,RPG','PC,PS4,Xbox','A chaotic looter shooter with humour and coop.','/images/borderlands2.jpg',4.6);
INSERT INTO games VALUES
(49,'Sekiro: Shadows Die Twice','FromSoftware','2019-03-22','Action,Adventure','PC,PS4,Xbox', 'A precise, skillbased action game set in Sengoku Japan.','/images/sekiro.jpg',4.7);
INSERT INTO games VALUES
(50,'Detroit: Become Human','Quantic Dream','2018-05-25','Adventure,Story','PC,PS4', 'A narrative driven game about androids and choice.','/images/detroit.jpg',4.4);
INSERT INTO games VALUES
(51,'BioShock','Irrational Games','2007-08-21',  'Shooter,Story','PC,PS3,PS4,Xbox','A dark atmospheric shooter set in the underwater city of Rapture.','/images/bioshock.jpg',4.8);
INSERT INTO games VALUES
(52,'Assassins Creed II','Ubisoft Montreal','2009-11-17' , 'Action,Adventure','PC,PS3,PS4,Xbox','Ezios iconic journey in Renaissance Italy.','/images/ac2.jpg',4.7);
INSERT INTO games VALUES
(53,'Assassins Creed IV: Black Flag','Ubisoft Montreal','2013-10-29', 'Action,Adventure','PC,PS4,Xbox,Switch','A pirate themed openworld Assassins Creed adventure.','/images/ac4.jpg',4.6);

INSERT INTO OR IGNORE games VALUES
(53,'Bird Game 3','Raja Studios','2025-10-29','Battle Royale','PC,PS5,Xbox,Switch','Fly youre own bird in a a huge online arena','/images/bg3.png',4.6,67000);

--removing games--
--SELECT * FROM games WHERE gameID = 1;--
--DELETE FROM games WHERE gameID = 1;--

--adding popularity column so i can sort by popularity in the frontend
ALTER TABLE games ADD COLUMN popularity INTEGER DEFAULT 0;