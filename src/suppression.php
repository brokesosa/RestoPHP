<?php
require_once 'connexion.php'; 

$num = htmlspecialchars($_GET['num_carte']);

if ($num > 0) {
    $sql_archive = "INSERT INTO archives SELECT * FROM client WHERE num_carte = $num";
     mysqli_query($connexion, $sql_archive);
    $sql = "DELETE FROM client WHERE num_carte = " . $num;
    
    if (mysqli_query($connexion, $sql)) {
        header("Location: ../index.php");
        exit();
    }
}

echo "Erreur de suppression";
?>