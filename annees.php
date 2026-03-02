<?php
// Récupère les identifiants dans un fichier de configuration
include('include/config.php');

// Initialise Twig
include('include/twig.php');
$twig = init_twig();

// Connexion à la base de données et force l'affichage des erreurs SQL
$pdo = new PDO('mysql:host=' . SERVER . ';dbname=' . BDD . ';charset=utf8', USER, PASSWORD);
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_WARNING);

// Récupération des années de création
$sql = 'SELECT DISTINCT annee_creation FROM fresques ORDER BY annee_creation'; // Requête SQL
$query = $pdo->prepare($sql);
$query->execute();
$tableau_annees = $query->fetchAll(PDO::FETCH_OBJ);

// Lancement du moteur Twig avec les données
echo $twig->render('annees.twig', [
  'tableau_annees' => $tableau_annees
]);
