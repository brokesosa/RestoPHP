<?php
    $serveur     = "localhost";
    $utilisateur = "root";
    $motdepasse  = "";
    $bdd         = "resto";

    $connexion = mysqli_connect($serveur, $utilisateur, $motdepasse, $bdd);

    if (!$connexion) {
    die("Erreur de connexion MySQL : " . mysqli_connect_error());
    }

    mysqli_set_charset($connexion, "utf8mb4");
?>