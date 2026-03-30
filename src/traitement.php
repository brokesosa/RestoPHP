<?php
require_once 'connexion.php';

$nom = $_POST['nom'];
$num_categ  = $_POST['id_categorie'];
$caution    = $_POST['caution'];
$date_carte = $_POST['date_carte'];

if (empty($nom) || $num_categ === 0) {
    //empty = verifie si une variable est vide ou non
    header('Location: ../index.php');
    exit;
}

$sql = "INSERT INTO client (nom, num_categ, caution, date_carte) 
        VALUES ('" . $nom . "', " . $num_categ . ", " . $caution . ", '" . $date_carte . "')";

if (mysqli_query($connexion, $sql)) {
    header('Location: ../index.php');
    exit;
} else {
    echo "Erreur lors de l'insertion : " . htmlspecialchars(mysqli_error($connexion));
}
?>