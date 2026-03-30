<?php

require_once 'connexion.php';


$num = $_POST['num_carte'];
$num_categ = $_POST['id_categorie'];
$caution  = $_POST['caution'];
$nom = $_POST['nom'];
$date_carte = $_POST['date_carte'];


if ($num > 0 && !empty($nom)) {
    //empty = verifie si le nom est vide
    
    $sql = "UPDATE client SET 
            nom = '" . $nom . "', 
            num_categ = " . $num_categ . ", 
            caution = " . $caution . ", 
            date_carte = '" . $date_carte . "' 
            WHERE num_carte = " . $num;

    
    if (mysqli_query($connexion, $sql)) {
        
        header('Location: ../index.php?status=success');
        exit;
    } else {
        
        echo "Erreur lors de la mise à jour : " . htmlspecialchars(mysqli_error($connexion));
    }

} else {
    
    echo "Données invalides.";
}
?>