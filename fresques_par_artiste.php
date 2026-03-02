<?php

// Initialise Twig
include('include/twig.php');
$twig = init_twig();

// Récupération de la variable $id sur l'URL
$id = (int)($_GET['id'] ?? 0);

// Récupère les identifiants dans un fichier de configuration
include('include/config.php');

// Connexion à la base de données et force l'affichage des erreurs SQL
$pdo = new PDO('mysql:host=' . SERVER . ';dbname=' . BDD . ';charset=utf8', USER, PASSWORD);
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_WARNING);

// Récupération des données 1 : listes des artistes pour le menu gauche
$sql = 'SELECT * FROM artistes'; // Requête SQL
$query = $pdo->prepare($sql);
$query->execute();
$tableau_artistes = $query->fetchAll(PDO::FETCH_ASSOC);

// Récupération des données 2 : listes des fresques de l'artiste $id
$sql = 'SELECT * FROM fresques WHERE fresques.idartiste = :id'; // Requête SQL
$query = $pdo->prepare($sql);
$query->bindValue(':id', $id, PDO::PARAM_INT);
$query->execute();
$tableau_fresques = $query->fetchAll(PDO::FETCH_ASSOC);

// Récupération du nom de l'artiste pour l'affichage
$sql = 'SELECT nom FROM artistes WHERE id = :id'; // Requête SQL
$query = $pdo->prepare($sql);
$query->bindValue(':id', $id, PDO::PARAM_INT);
$query->execute();
$artiste = $query->fetch(PDO::FETCH_ASSOC);

// Lancement du moteur Twig avec les données
echo $twig->render('fresques_par_artiste.twig', [
  'tableau_artistes' => $tableau_artistes,
  'tableau_fresques' => $tableau_fresques,
  'artiste' => $artiste
]);
