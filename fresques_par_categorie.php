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

// Récupération des données 1 : listes des catégories pour le menu gauche
$sql = 'SELECT * FROM categories'; // Requête SQL
$query = $pdo->prepare($sql);
$query->execute();
$tableau_categories = $query->fetchAll(PDO::FETCH_ASSOC);

// Récupération des données 2 : listes des fresques de la catégorie $id
$sql = 'SELECT * FROM fresques WHERE fresques.idcategorie = :id'; // Requête SQL
$query = $pdo->prepare($sql);
$query->bindValue(':id', $id, PDO::PARAM_INT);
$query->execute();
$tableau_fresques = $query->fetchAll(PDO::FETCH_ASSOC);

// Récupération du nom de la catégorie pour l'affichage
$sql = 'SELECT nom FROM categories WHERE id = :id'; // Requête SQL
$query = $pdo->prepare($sql);
$query->bindValue(':id', $id, PDO::PARAM_INT);
$query->execute();
$categorie = $query->fetch(PDO::FETCH_ASSOC);

// Lancement du moteur Twig avec les données
echo $twig->render('fresques_par_categorie.twig', [
  'tableau_categories' => $tableau_categories,
  'tableau_fresques' => $tableau_fresques,
  'categorie' => $categorie
]);
