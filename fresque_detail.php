<?php

// Initialise Twig
include('include/twig.php');
$twig = init_twig();

// Récupère les identifiants dans un fichier de configuration
include('include/config.php');

// Récupération de la variable $id sur l'URL
$id = (int)($_GET['id'] ?? 0);

// Connexion à la base de données et force l'affichage des erreurs SQL
$pdo = new PDO('mysql:host=' . SERVER . ';dbname=' . BDD . ';charset=utf8', USER, PASSWORD);
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_WARNING);

// Récupération des données 2 : listes des fresques de l'artiste $id
$sql = 'SELECT fresques.*, artistes.nom AS artiste, categories.nom AS categorie
FROM fresques
JOIN categories ON fresques.idcategorie = categories.id
JOIN artistes ON fresques.idartiste = artistes.id
WHERE fresques.id = :id;'; // Requête SQL
$query = $pdo->prepare($sql);
$query->bindValue(':id', $id, PDO::PARAM_INT);
$query->execute();
$tableau_fresque = $query->fetch(PDO::FETCH_ASSOC);

// Lancement du moteur Twig avec les données
echo $twig->render('fresque_detail.twig', [
  'tableau_fresque' => $tableau_fresque
]);
