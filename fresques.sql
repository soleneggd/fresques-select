-- phpMyAdmin SQL Dump
-- version 4.9.5
-- https://www.phpmyadmin.net/
--

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";

--
-- Base de données : `fresques`
--

-- --------------------------------------------------------

--
-- Structure de la table `artistes`
--

CREATE TABLE `artistes` (
  `id` int(11) NOT NULL,
  `nom` varchar(80) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `artistes`
--

INSERT INTO `artistes` (`id`, `nom`) VALUES
(1, 'Inconnu'),
(2, 'Gérard Kraemer'),
(3, 'Marc Finiels'),
(4, 'Bernard Latuner'),
(5, 'Christian Chaboute'),
(6, 'Ekiem Mosta Stom 500'),
(7, 'Thomas Rehberger'),
(8, 'Charles Folk'),
(9, 'Shaka (Marchal Mithouard)'),
(10, 'Sylvie Herzog'),
(11, 'Ferdinand Wagner Restaurée par Bernard Latuner en 1977'),
(12, 'Christian Geiger'),
(13, 'Ernest Meichler'),
(14, 'Tonce'),
(15, 'Daniel Dyminsky'),
(16, 'Paolo Da Silva'),
(17, 'Ecole d\'Art de Mulhouse et de Haute Alsace'),
(18, 'Cité de la Création'),
(19, 'INTI'),
(20, 'Johanny Melloul'),
(21, 'Pierre Fraenkel'),
(22, 'Erro'),
(23, 'Claude Gebhart'),
(24, 'Patrice Hoff'),
(25, 'François Zenner'),
(26, 'Fernand D\'Onofrio'),
(27, 'Jean-Paul Brucker'),
(28, 'Fabio Rieti'),
(29, 'Slimane Dzine - Karita Theera'),
(30, 'Marcel Schueller'),
(31, 'Association Porte du Miroir'),
(32, 'Bernard Quesniau'),
(33, 'Bernard  Quesniau'),
(34, 'Muriel Heissler Chir Mandelsaft'),
(35, 'Malika Tabib');

-- --------------------------------------------------------

--
-- Structure de la table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `nom` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `categories`
--

INSERT INTO `categories` (`id`, `nom`) VALUES
(1, 'Autre'),
(2, 'Création artistique'),
(3, 'Fresque enseigne et publicitaire'),
(4, 'Fresque, décor peint et historique'),
(5, 'Street Art');

-- --------------------------------------------------------

--
-- Structure de la table `fresques`
--

CREATE TABLE `fresques` (
  `id` int(11) NOT NULL,
  `idcategorie` int(11) DEFAULT NULL,
  `idartiste` int(11) DEFAULT NULL,
  `etat_oeuvre` varchar(12) DEFAULT NULL,
  `photo` varchar(99) DEFAULT NULL,
  `etat_support` varchar(12) DEFAULT NULL,
  `commentaire` varchar(254) DEFAULT NULL,
  `support` varchar(18) DEFAULT NULL,
  `annee_creation` varchar(4) DEFAULT NULL,
  `geo_point_2d` varchar(27) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Déchargement des données de la table `fresques`
--

INSERT INTO `fresques` (`id`, `idcategorie`, `idartiste`, `etat_oeuvre`, `photo`, `etat_support`, `commentaire`, `support`, `annee_creation`, `geo_point_2d`) VALUES
(1, 1, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Thénard_46.JPG', 'Très bon', 'Statues décoratives', 'Divers', '', '47.7496077665,7.3236285516'),
(2, 1, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/tell-R.JPG', 'Très bon', 'Statue de Guillaume Tell', 'Divers', '', '47.7464213428,7.33921366631'),
(3, 1, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Boulangers_18.JPG', 'Très bon', 'Frise', 'Façade', '', '47.7465701428,7.33661793707'),
(4, 1, 1, 'Moyen', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Henriette_7.JPG', 'Très dégradé', 'Frise - guirlande de fleurs', 'Façade', '', '47.7464527726,7.33757989598'),
(5, 1, 2, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Kingersheim_125.JPG', 'Très bon', 'La Roue de Mulhouse Fresque composée de bardeaux colorés', 'Pignon aveugle', '1986', '47.7757353685,7.32836393899'),
(6, 1, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Drouot_(5).JPG', 'Très bon', 'Les écussons des provinces de Bretagne', 'Façade', '', '47.7594310774,7.36188768304'),
(7, 1, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Kaysersberg_12.JPG', 'Très bon', 'Ecusson de la ville de Kaysersberg (68) Fresque composé de bardeaux colorés', 'Pignon aveugle', '', '47.7752258193,7.3262449556'),
(8, 2, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/wolf-P.JPG', 'Très bon', 'Trompe l\'oeuil \"Jumanjy\" réalisé par les élèves, dans la cour de l\'école Wolf', 'Façade', '', '47.7598157561,7.33862940899'),
(9, 2, 2, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/illzach_96.JPG', 'Dégradé', 'Hommage au cirque', 'Pignon aveugle', '', '47.7567212382,7.34431629576'),
(10, 2, 3, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Synagogue_6.JPG', 'Bon', 'Fresque enseigne de la boulangerie autrefois présente en R de C du bâtiment', 'Façade', '1993', '47.7448715495,7.33486847958'),
(11, 2, 4, 'Moyen', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Metz_1.JPG', 'Très bon', '\"Paradis perdus\" \"Un Lascaux\" mulhousien en entrée du parking du Centre Europe', 'Divers', '1995', '47.7491845387,7.34214125785'),
(12, 2, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Loi_7.JPG', 'Bon', 'Fresque décorative', 'Pignon aveugle', '', '47.7462084268,7.33325654798'),
(13, 2, 3, 'Très dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Kennedy_28.JPG', 'Très dégradé', '\"La ribambelle\" Silhouettes sur le mur longeant le parking Centre.', 'Mur de clôture', '1996', '47.7489011804,7.33457034646'),
(14, 2, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/mieg_2.JPG', 'Très bon', 'La bibliothèque Trompe l\'oeuil sur la façade d\'un cabinet d\'avocat', 'Divers', '', '47.7515767258,7.34603963978'),
(15, 3, 1, 'Moyen', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Lutterbach_87.JPG', 'Très dégradé', 'Fresque publicitaire en lien avec l\'activité présente dans le bâtiment (blanchisserie industriel)', 'Mur de clôture', '', '47.7444945664,7.31638522639'),
(16, 4, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Altkirch_78.JPG', 'Très bon', 'Écusson de la ville de Brunstatt', 'Façade', '', '47.736587807,7.33285507978'),
(17, 4, 5, 'Moyen', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Mercière_2.JPG', 'Très dégradé', 'Fenêtre en trompe l\' il Sensibilisation à la prise en charge du handicap mental dans la vie de la cité.', 'Pignon aveugle', '1991', '47.7469305603,7.33983579276'),
(18, 4, 1, 'Moyen', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Réunion_11.JPG', 'Dégradé', 'Décors en trompe l\' il dans la tradition mulhousienne', 'Façade', '', '47.7465656845,7.33866137368'),
(19, 4, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Réunion_7.JPG', 'Très bon', 'Décors peints dans la tradition mulhousienne', 'Façade', '', '47.7464953442,7.33888488264'),
(20, 5, 6, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Stoessel_50.JPG', 'Très bon', 'Street Art Fresque réalisée dans le cadre d\'un festival Bozar 2015', 'Façade', '2015', '47.7346302367,7.31701254714'),
(21, 5, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Mertzau_57.JPG', 'Moyen', 'Street Art Façade du Noumatrouf (salle de spectacle)', 'Façade', '', '47.7615103191,7.33302065428'),
(22, 5, 1, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Kaysersberg_terrain_de_sport.JPG', 'Très dégradé', 'Fresque et tags sur le mur du terrain de sport groupe scolaire V. Hugo', 'Mur de clôture', '', '47.7741707556,7.32589614532'),
(23, 5, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Henriette_34.JPG', 'Très bon', 'Graffitis sur rideau métallique', 'Rideau métallique', '', '47.7461644987,7.33660036144'),
(24, 1, 7, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/soultz_54.JPG', 'Bon', 'Message codé. Création artistique le long de la ligne 1 du tram', 'Façade', '2010', '47.7691906799,7.32158588072'),
(25, 1, 1, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Ribeauvillé_17.JPG', 'Très dégradé', 'Mosaïque décorative (école Victor Hugo)', 'Mur de clôture', '', '47.7734289542,7.32457228611'),
(26, 1, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Printemps_16.JPG', 'Très bon', 'Mosaïque décorative', 'Façade', '', '47.7497093862,7.34892486391'),
(27, 1, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Albert_camus_63_(2).JPG', 'Très bon', 'Mosaïque décorative', 'Façade', '', '47.7307895722,7.30058258247'),
(28, 1, 8, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Europe_2.JPG', 'Très bon', 'Les Euronanas', 'Mur de clôture', '1971', '47.7497510946,7.3400428748'),
(29, 2, 2, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Bourtz_8.jpg', 'Dégradé', '\"L\'humanité dans le Monde\" Représentation d\'une ronde d\'enfants, dans la cour de l\'Ecole Sébastien Bourtz.', 'Pignon aveugle', '1991', '47.7668968391,7.32095890071'),
(30, 2, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Soultz_126.JPG', 'Bon', 'Scène de chasse', 'Façade', '', '47.7738682459,7.32093308091'),
(31, 2, 9, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/teutonique_2.JPG', 'Dégradé', 'Street Art - Portrait de Jacques Latscha, Docteur en droit, né à Mulhouse (1927 - 2005)', 'Façade', '2013', '47.7459062663,7.33776476827'),
(32, 2, 7, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Colmar_55.JPG', 'Très bon', 'Message codé Création artistique le long de la ligne 1 du tram', 'Façade', '2010', '47.7542341546,7.33650337555'),
(33, 2, 10, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Albert_camus_36.jpg', 'Très bon', 'Fresque faisant référence à  la résidence \"les peupliers\" et à la rue A. Camus', 'Pignon aveugle', '2015', '47.7348609316,7.30224635305'),
(34, 2, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Hêtre_8.JPG', 'Très bon', 'Illustration de la fable \"le Corbeau et le Renard\" de Jean de La Fontaine', 'Pignon aveugle', '', '47.744202893,7.31940382211'),
(35, 2, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Repo_38.JPG', 'Très bon', 'Fresque Décorative', 'Pignon aveugle', '', '47.7613159671,7.34501462579'),
(36, 2, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Franklin_5.JPG', 'Dégradé', 'Fresque Décorative', 'Pignon aveugle', '', '47.7510049033,7.33266958605'),
(37, 3, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Soultz_75_(1).JPG', 'Bon', 'Fresque enseigne', 'Façade', '', '47.7708939338,7.32085434254'),
(38, 4, 2, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Gymnastes_n°_17.JPG', 'Très bon', 'Home Saint-Jean (maison d\'enfant à caractère social) peinture mural représentant la vision des groupes d\'âge dans les fenêtres', 'Pignon aveugle', '2015', '47.7553270911,7.34663999934'),
(39, 4, 11, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Metz_(Bollwerk).JPG', 'Très bon', 'Fresque commémorative. Référence à la défense de Mulhouse par le bourgmestre Ulrich de Dornach , lors de la tentative d\'invasion par Martine Malterer, en 1395', 'Façade', '', '47.7485560933,7.34209163895'),
(40, 4, 1, '', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/', '', '', '', '', '47.7462181856,7.33670904098'),
(41, 4, 12, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Gutenberg_9.JPG', 'Très bon', 'Décors en trompe l\' il dans la tradition mulhousienne', 'Pignon aveugle', '1997', '47.7468886128,7.33196440038'),
(42, 4, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Réunion_1.JPG', 'Très bon', 'Décors peints dans la tradition mulhousienne', '', '', '47.7464639201,7.33907385876'),
(43, 4, 13, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Franciscains_50.JPG', 'Très bon', 'Représentation de Till Eulenspiegel, personnage de légende dans le  pays rhénan,', 'Façade', '', '47.7481715285,7.33602731826'),
(44, 4, 2, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Bretagne_(2).JPG', 'Très bon', 'Personnages en costumes traditionnels bretons', 'Pignon aveugle', '1991', '47.7600101152,7.36188275919'),
(45, 5, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Gutenberg-transfo.JPG', 'Très bon', 'Trompe l\' il \"effet corten\" sur un bâtiment technique', 'Bâtiment technique', '', '47.7464098374,7.33132627595'),
(46, 5, 1, '', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/', '', '', '', '', '47.748375518,7.33469211435'),
(47, 5, 1, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/belette_4.JPG', 'Très dégradé', 'Graffitis sur les murs ceinturant le plateau sportif du quartier', 'Mur de clôture', '', '47.7594858715,7.34025904062'),
(48, 5, 1, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/DMC_28_(1).JPG', 'Dégradé', 'Graffitis sur la façade du gymnase Euronef', 'Façade', '', '47.7522323205,7.31362364879'),
(49, 5, 14, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/kienzler_5.JPG', 'Très bon', 'Street Art Fresque réalisée dans le cadre du festival Bozar 2015', 'Façade', '2015', '47.7365833379,7.30150329115'),
(50, 5, 1, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Gay_lussac.JPG', 'Dégradé', 'treet art sur le mur de clôture du terrain d\'évolution, rue de Gay Lussac', 'Mur de clôture', '', '47.7444272257,7.32912701762'),
(51, 5, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Trois_rois_42.JPG', 'Bon', 'Graffitis sur rideau métallique', 'Rideau métallique', '', '47.7456620319,7.33533522874'),
(52, 5, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Trois_rois_48a.JPG', 'Bon', 'Graffitis sur rideau métallique', 'Rideau métallique', '', '47.7459885541,7.33558879175'),
(53, 4, 13, 'Moyen', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Couvent_7.JPG', 'Moyen', 'Porte-étendard, garde suisse mulhousien', 'Façade', '', '47.7480864593,7.33623375939'),
(54, 4, 15, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Kennedy_22.JPG', 'Très bon', '\"La cathédrale de la science\" référence à la chimie sur le mur de la 1ère Ecole de chimie de Mulhouse', 'Pignon aveugle', '1991', '47.748283873,7.3333976519'),
(55, 5, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Fénélon_(2).JPG', 'Très bon', 'Street-art sur des panneaux en bois', 'Façade', '', '47.7337311156,7.30701643281'),
(56, 1, 1, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Tilleul_2.JPG', 'Dégradé', 'Statue décorative', 'Divers', '', '47.7512219604,7.33971724697'),
(57, 1, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/sellier_10.JPG', 'Bon', 'Bardeaux colorés', 'Pignon aveugle', '', '47.7574229313,7.34571777977'),
(58, 1, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/mieg_3.JPG', 'Très bon', 'Statue bleue', 'Divers', '', '47.7514640275,7.34591496088'),
(59, 1, 2, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Mutualité_11.JPG', 'Bon', 'La chouette. Fresque composée de bardeaux colorés', 'Pignon aveugle', '', '47.7559825669,7.34455468887'),
(60, 1, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Aristide_briand_32.JPG', 'Très bon', 'Paysage. Fresque composée de bardeaux colorés', 'Pignon aveugle', '', '47.7495748721,7.32702026635'),
(61, 1, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Europe_3.jpg', 'Très bon', 'Les Abeilles', 'Façade', '1971', '47.7501106832,7.34117409949'),
(62, 2, 7, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Tuillerie_32.JPG', 'Très bon', 'Message codé. Création artistique le long de la ligne 1 du tram', 'Façade', '2010', '47.771051576,7.32620881197'),
(63, 2, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Moselle_6.JPG', 'Très bon', 'Le MUR (Modulable Urban Reactif) Surface mise a disposition des artistes pour la réalisation de fresques éphémères (1/mois)', 'Façade', '', '47.7481554878,7.33969777113'),
(64, 2, 16, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Ban_1.JPG', 'Très bon', 'Décors peints dans la tradition mulhousienne', 'Façade', '2003', '47.7767787179,7.31953023309'),
(65, 2, 17, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Neppert_2.JPG', 'Dégradé', 'Hommage à l\'industrie textile mulhousienne', 'Façade', '1996', '47.7554358797,7.33961476342'),
(66, 2, 18, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Sauvage_29.JPG', 'Bon', 'Trompe l\' il de 400 m² évoquant la mode d\'hier et d\'aujourd\'hui', 'Façade', '1993', '47.7479709749,7.33920348113'),
(67, 2, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Europe_1.JPG', 'Bon', 'Paysage en trompe l\' il', 'Façade', '', '47.7511604656,7.34282488085'),
(68, 2, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Alfred_werner_21(2).JPG', 'Bon', 'Silhouettes\\nToile tendue sur les façades de L\'Institut Supérieur Textile d\'Alsace (ISTA)', 'Divers', '', '47.7309415321,7.3086843521'),
(69, 2, 19, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/20a_bld_Roosevelt.JPG', 'Très bon', 'El Sambrador (le semeur)', 'Pignon aveugle', '2014', '47.7501274857,7.33027973578'),
(70, 2, 20, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Aristide_briand_59.JPG', 'Très bon', 'Fresque street art réalisé sur des panneaux de bois', 'Divers', '', '47.7484122717,7.32413126041'),
(71, 2, 7, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Colmar_1a.JPG', 'Très bon', 'Message codé Création artistique le long de la ligne 1 du tram', 'Pignon aveugle', '2010', '47.7500508181,7.33845463256'),
(72, 2, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Moselle_9.JPG', 'Très bon', 'Visages Fresques réalisées sur les vitrines d\'un local commercial vacant', 'Divers', '', '47.7480938757,7.33980542138'),
(73, 2, 21, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Sauvage_n°_44.JPG', 'Très bon', 'TOUTAKOU TU ME REGARDE L\' uvre composée d\'un texte en relief vient interpeller le passant se dirigeant vers le centre-ville. La couleur rouge est un clin d\' il au passé textile de Mulhouse et au rouge andrinople autrefois utilisé pour la teinture des ind', 'Pignon aveugle', '2012', '47.7480860997,7.33964444147'),
(74, 2, 22, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/mieg_1.JPG', 'Très bon', 'Fresque satirique', 'Divers', '', '47.7514689313,7.34587033813'),
(75, 3, 1, 'Moyen', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Soultz_148.JPG', 'Moyen', 'Personnages - Fresque enseigne', 'Façade', '1987', '47.7758437414,7.31989988086'),
(76, 3, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Zu_Rhein_113.JPG', 'Bon', 'Fresque Enseigne', 'Divers', '', '47.7452304973,7.31108585245'),
(77, 3, 1, 'Moyen', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Romains_87.JPG', 'Dégradé', 'Fresque enseigne', 'Façade', '1987', '47.7740003508,7.32263845846'),
(78, 3, 23, 'Moyen', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Alfred_werner_5.JPG', 'Dégradé', 'Fresque évoquant l\'activité présente dans le bâtiment (réfectoire)', 'Façade', '1987', '47.7310681942,7.31126823064'),
(79, 3, 24, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Bâle_106.JPG', 'Très bon', 'Fresque enseigne', 'Pignon aveugle', '', '47.7502910224,7.35219434193'),
(80, 3, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Bâle_147.JPG', 'Très bon', 'Fresque enseigne', 'Façade', '', '47.7503725549,7.35147891252'),
(81, 3, 1, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Justice_9.JPG', 'Dégradé', 'Fresque enseigne peinte sur un rideau métallique', 'Rideau métallique', '', '47.7479949998,7.34030202187'),
(82, 4, 1, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Kennedy_24.JPG', 'Très dégradé', 'Hommage aux grandes industries mulhousiennes et à leurs fondateurs sur le mur de l\'Ecole Cour de Lorraine (côté parking CCI)', 'Mur de clôture', '', '47.7485881849,7.33436172798'),
(83, 4, 25, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Bâle_57.JPG', 'Très bon', 'Décors peints dans la tradition mulhousienne', 'Façade', '', '47.7474233563,7.34616581164'),
(84, 4, 4, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Soultz_135.JPG', 'Dégradé', 'Trompe l\' il  : fenêtre ouvrant sur la Place de la Réunion', 'Pignon aveugle', '1997', '47.7761080756,7.31945237584'),
(85, 4, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Colmar_79.JPG', 'Dégradé', 'Fenêtres en trompe l\'oeil', 'Pignon aveugle', '1991', '47.7558849718,7.33616222421'),
(86, 4, 2, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Merles_80.JPG', 'Bon', 'illustration d\'une gare en référence au musée du chemin de fer', 'Façade', '', '47.7554512298,7.34658103509'),
(87, 4, 2, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Drouot_(1).JPG', 'Très bon', 'Représentation d\'Antoine Drouot , qui a donné son nom au quartier', 'Pignon aveugle', '1991', '47.7601264634,7.36114784792'),
(88, 4, 26, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Dreyfus_1.JPG', 'Bon', 'La fresque \"des symboles mulhousiens\", également appelée, \"les échasses\" ou \"les géants\"', 'Pignon aveugle', '2002', '47.7481652567,7.3367168354'),
(89, 4, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Réunion_9.JPG', 'Très bon', 'Décors peints dans la tradition mulhousienne', 'Façade', '1993', '47.7465237941,7.33878795934'),
(90, 4, 1, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Arsenal_50.JPG', 'Dégradé', 'Fresque décorant le contour d\'une porte', 'Divers', '', '47.7471191809,7.33300738788'),
(91, 4, 27, 'Moyen', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Réunion_2.JPG', 'Dégradé', 'Décors peints sur les façades de l\'ancien Hôtel de Ville. A l\'origine, dans un souci d\'économie, la façade avait été réalisée avec fenêtres en trompe l\' il. Montaigne parlait d\'un Palais doré', 'Façade', '1987', '47.7466332728,7.33921480777'),
(92, 4, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Bourse_14.JPG', 'Très bon', 'Reproduction de gravures du Mulhouse d\'autrefois', 'Façade', '', '47.7451115934,7.34371004792'),
(93, 4, 12, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Kennedy_1.JPG', 'Très bon', 'Paysage en trompe l\'oeil', 'Pignon aveugle', '2000', '47.7476175016,7.33245941124'),
(94, 5, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Pêcheurs.JPG', 'Bon', 'Façades et murs de clôture d\'une usine (ex SACM) consacrés au street-arts dans le cadre du festival Bozar', 'Façade', '', '47.7415852234,7.32634107006'),
(95, 4, 2, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Bretagne_(1).JPG', 'Très bon', 'Personnages en costumes traditionnels bretons', 'Pignon aveugle', '1991', '47.7601102335,7.36188505758'),
(96, 4, 12, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/dollfus_(Engel)_16.JPG', 'Très bon', 'Le vieux Mulhouse et la place de la Paix vers 1900', 'Pignon aveugle', '1995', '47.7502839056,7.33252800093'),
(97, 4, 28, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/preiss_33.JPG', 'Bon', 'La \"Bugatti\" Clin d\'oeil au musée de l\'Automobile', 'Pignon aveugle', '1987', '47.7454956144,7.33054001886'),
(98, 4, 28, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Franciscains_20.JPG', 'Dégradé', 'Fresque des personnages mulhousiens Hommage aux personnages célèbres de Mulhouse et du \"Milhüserwagges\" (gavroche mulhousien)', 'Pignon aveugle', '1992', '47.747573574,7.3340274045'),
(99, 4, 18, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Maréchaux_22.JPG', 'Dégradé', 'Décors en trompe l\' il dans la tradition mulhousienne. Clin d\' il à la l\'ancienne caserne des pompiers présente Cour des Maréchaux', 'Façade', '1991', '47.7482828835,7.33808319957'),
(100, 4, 28, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Justice_32.JPG', 'Bon', 'Fenêtres en trompe l\'oeil', 'Pignon aveugle', '1989', '47.7483543683,7.34187629173'),
(101, 5, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Navigation_OM.JPG', 'Très bon', 'Street Art sur aire de présentation des ordures ménagères', 'Divers', '', '47.7593320729,7.35494332992'),
(102, 5, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/soultz_71.JPG', 'Bon', 'Motifs de feuilles et de papillons sur un bâtiment technique', 'Bâtiment technique', '', '47.7702624314,7.32088931488'),
(103, 5, 2, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/88_avenue_Aristide_Briand.JPG', 'Très bon', 'Fenêtre en trompe l\' il ouvrant sur la prairie', 'Façade', '2013', '47.7482710643,7.32290654792'),
(104, 5, 29, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/roosevelt_n°_3.JPG', 'Très bon', 'Street Art Surface mise a disposition d\'artistes pour la réalisation de fresques', 'Façade', '2015', '47.747465243,7.33188857552'),
(105, 1, 2, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Merles_47.jpg', 'Bon', 'Le Coq. Fresque composée de bardeaux colorés', 'Façade', '', '47.7558102676,7.34470381868'),
(106, 1, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Boulangers_10.JPG', 'Très bon', 'Statue', 'Divers', '', '47.7464495538,7.33638890605'),
(107, 1, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Boulangers_14.JPG', 'Très bon', 'Statue', 'Divers', '', '47.7465035473,7.33649210988'),
(108, 1, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Boulangers_16.JPG', 'Très bon', 'Frise', 'Façade', '', '47.746535239,7.33655254672'),
(109, 1, 30, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Isly_4.JPG', 'Très bon', 'Blason du Haut-Rhin Mosaïque composée de bardeaux de couleur et sur lesquels sont imprimées les empruntes de 2000 élèves mulhousiens.', 'Pignon aveugle', '2001', '47.7421377093,7.33979422045'),
(110, 1, 2, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Alliés_6.JPG', 'Bon', 'Le perroquet. Fresque composée de bardeaux colorés', 'Façade', '', '47.7562629425,7.34443050351'),
(111, 1, 1, 'Moyen', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Brustlein.jpg', 'Très dégradé', 'Mosaïque décorative - école Jean Zay', 'Mur de clôture', '', '47.7530013355,7.31055968424'),
(112, 1, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Kaysersberg_(chaufferie).JPG', 'Très bon', 'Sculpture Pablo Picasso', 'Façade', '', '47.7749654178,7.32726827552'),
(113, 2, 31, 'Moyen', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Sauveur.JPG', 'Dégradé', 'Hommage au quartier de la Porte du Miroir et à l\'ancienne Fonderie', 'Pignon aveugle', '1999', '47.7411363541,7.33112709391'),
(114, 2, 4, 'Très dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Europe_22.JPG', 'Très dégradé', '\"Paradis perdus\" \"Un Lascaux\" mulhousien en entrée du parking du Centre Europe', 'Façade', '1995', '47.7510587074,7.34415985599'),
(115, 2, 32, 'Moyen', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Arsenal_48.JPG', 'Moyen', 'Avion et personnages Fresque sur la façade  d\'un cabinet d\'architecture, L\'homme qui vol n\'est autre que l\'architecte.', 'Façade', '', '47.7470528751,7.33310057107'),
(116, 2, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Tunnel.JPG', 'Très bon', 'Street-art Référence au train sur le mur du pont passant sous la voie ferrée,', 'Divers', '', '47.7438904633,7.31608895055'),
(117, 2, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Runtz_39.JPG', 'Très bon', 'Hommage à la laiterie Schmitlin , autrefois présente sur le site.', 'Pignon aveugle', '2002', '47.7525988015,7.33475339625'),
(118, 2, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Ballon_18.JPG', 'Très bon', 'Fresque enseigne', 'Façade', '', '47.7512749678,7.33703365688'),
(119, 2, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Paille_5.JPG', 'Très bon', 'La maison Mondrian Hommage au peintre Piet Mondian (1872-1944)', 'Façade', '', '47.7487382213,7.33761347915'),
(120, 2, 33, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Arsenal_50a.JPG', 'Très dégradé', 'Personnage Fresque sur la façade d\'un cabinet d\'architecture.', 'Façade', '', '47.7471066032,7.33309554519'),
(121, 2, 7, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Colmar_60.JPG', 'Très bon', 'Message codé Création artistique le long de la ligne 1 du tram', 'Façade', '2010', '47.7541618999,7.33688938855'),
(122, 2, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Marceau_30.JPG', 'Très bon', 'Fresque décorative', 'Pignon aveugle', '', '47.7596464726,7.34158917453'),
(123, 2, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Fénélon_(1).JPG', 'Très bon', 'Paysage imaginaire sur la façade d\'un accueil pour enfant', 'Façade', '', '47.7334895285,7.30710726153'),
(124, 2, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Rhône_13.JPG', 'Dégradé', 'Fresque décorative  sur le mur bordant l\'aire de jeux dans l\'enceinte de l\'hôpital de jour', 'Mur de clôture', '', '47.7421683717,7.33885078594'),
(125, 3, 24, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Altkirch_47.JPG', 'Très bon', 'Paysage en trompe l\'oeil. Fresque décorant le parking d\'une boucherie', 'Mur de clôture', '2012', '47.7372471916,7.33533148734'),
(126, 3, 25, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Raisin_14.JPG', 'Très bon', 'Frise enseigne', 'Façade', '', '47.7466480737,7.33585094741'),
(127, 3, 15, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Albert_camus_57.JPG', 'Très bon', 'Fresque du centre de rééducation', 'Façade', '1995', '47.7322835543,7.30147783923'),
(128, 3, 12, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Horticulture_33.JPG', 'Très bon', 'Evocation du lien intergénérationnel sur le pignon d\'une maison de retraite. La dame au premier plan, est la grand-mère de l\'artiste.', 'Façade', '1994', '47.74191339,7.34647537882'),
(129, 3, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Murbach_15.JPG', 'Très bon', 'Fresque sur l\'entrée de l\'école ABCM Zweisprachigkeit - Inspiration BD', 'Façade', '', '47.7427042706,7.31454951638'),
(130, 3, 12, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Trois_rois_31.JPG', 'Très dégradé', 'Fresque enseigne réalisée par le cuisiniste autrefois présent dans ce local', 'Façade', '', '47.7454224233,7.33497887145'),
(131, 3, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Kingersheim_80.JPG', 'Très bon', 'Fresque Enseigne', 'Façade', '', '47.7722305391,7.32704641878'),
(132, 3, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Bâle_108.JPG', 'Très bon', 'Fresque publicitaire', 'Pignon aveugle', '1991', '47.7503599907,7.35276477544'),
(133, 4, 2, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/alliés_8.JPG', 'Dégradé', 'Hommage au cirque', 'Pignon aveugle', '', '47.7565583792,7.34426915859'),
(134, 4, 34, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Gluck_n°_57-59.JPG', 'Très bon', 'Tissons des liens fresque née d\'une réflexion sur le bien vivre ensemble et le passé industriel de Mulhouse', 'Divers', '2015', '47.7556561494,7.31985989318'),
(135, 4, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Altkirch_86.JPG', 'Très bon', 'Ecusson de la ville d\'Altkirch', 'Façade', '', '47.7362773338,7.33227034657'),
(136, 4, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Arsenal_38.JPG', 'Très bon', 'Écussons de Mulhouse, Colmar et du Haut-Rhin', 'Façade', '', '47.746751165,7.33356872893'),
(137, 4, 2, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Drouot_(2).JPG', 'Très bon', 'Représentation d\'Antoine Drouot , qui a donné son nom au quartier', 'Pignon aveugle', '1991', '47.760026345,7.36114553642'),
(138, 4, 1, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Mercière_5-7-9.JPG', 'Très bon', 'Décors en trompe l\' il dans la tradition mulhousienne', 'Façade', '', '47.7471773786,7.33928920478'),
(139, 4, 15, 'Très bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/preiss_17.JPG', 'Très bon', 'Fresque commémorant le bicentenaire du rattachement de Mulhouse à la France', 'Pignon aveugle', '1998', '47.7444887439,7.33172693236'),
(140, 4, 12, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Couvent_23.JPG', 'Très dégradé', 'Le Lansquenet', 'Pignon aveugle', '1996', '47.7488026782,7.33553621684'),
(141, 4, 28, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Franciscains_24.JPG', 'Dégradé', 'Fresque des personnages mulhousiens Hommage aux personnages célèbres de Mulhouse', 'Pignon aveugle', '1991', '47.7476609919,7.33409911383'),
(142, 5, 35, 'Moyen', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Navigation.jpg', 'Bon', 'Street Art (personnages et stade) sur le mur du terrain d\'évolution du stade Drouot', 'Divers', '', '47.756098324,7.36053270971'),
(143, 5, 1, 'Bon', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/Kaysersberg_bât_technique.JPG', 'Dégradé', 'Fresque motifs divers sur un local technique', 'Bâtiment technique', '', '47.7749413132,7.32758292334'),
(144, 5, 1, 'Dégradé', 'https://intranet-ext2.mulhouse.fr/opendata/image/TOURISME/FRESQUES/DMC_28_(2).jpg', 'Dégradé', 'Graffitis sur le  mur arrière d\'un garage', 'Divers', '', '47.7523236151,7.31410578954');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `artistes`
--
ALTER TABLE `artistes`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `fresques`
--
ALTER TABLE `fresques`
  ADD PRIMARY KEY (`id`);
COMMIT;
