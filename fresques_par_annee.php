<?php

// Initialise Twig
include('include/twig.php');
$twig = init_twig();

// Récupération de la variable $annee sur l'URL
$annee = (int)($_GET['annee'] ?? 0);

// Récupère les identifiants dans un fichier de configuration
include('include/config.php');

// Connexion à la base de données et force l'affichage des erreurs SQL
$pdo = new PDO('mysql:host=' . SERVER . ';dbname=' . BDD . ';charset=utf8', USER, PASSWORD);
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_WARNING);

// Récupération des années de création
$sql = 'SELECT DISTINCT annee_creation FROM fresques ORDER BY annee_creation'; // Requête SQL
$query = $pdo->prepare($sql);
$query->execute();
$tableau_annees = $query->fetchAll(PDO::FETCH_OBJ);

// Récupération des données 2 : listes des fresques de l'année $annee
$sql = 'SELECT * FROM fresques WHERE fresques.annee_creation = :annee'; // Requête SQL
$query = $pdo->prepare($sql);
$query->bindValue(':annee', $annee, PDO::PARAM_INT);
$query->execute();
$tableau_fresques = $query->fetchAll(PDO::FETCH_ASSOC);

// Lancement du moteur Twig avec les données
echo $twig->render('fresques_par_annee.twig', [
  'tableau_annees' => $tableau_annees,
  'tableau_fresques' => $tableau_fresques,
  'annee' => $annee
]);
