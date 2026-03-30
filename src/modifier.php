<?php 
    require_once 'connexion.php';

    $num = isset($_GET['num_carte']) ? (int)$_GET['num_carte'] : 0;

    $sql = "SELECT * FROM client WHERE num_carte = " . $num;
    $result = mysqli_query($connexion,$sql);
    $client = mysqli_fetch_assoc($result);

    if (!$client) {
        header('Location: index.php');
        exit();
    }

?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Modifier Usager</title>
    <link rel="stylesheet" href="http://localhost:5173/src/style.css">
</head>
<body class="antialiased py-8">
    <div class="container-xl">
        <div class="card p-6 max-w-lg mx-auto">
            <h2 class="section-title">Modifier l'usager C<?php echo htmlspecialchars($num); ?></h2>
            
            <form action="src/update_traitement.php" method="POST" class="space-y-5">
                <input type="hidden" name="num_carte" value="<?php echo htmlspecialchars($num); ?>">

                <div class="form-group">
                    <label>Nom complet</label>
                    <input type="text" name="nom" class="input-field" value="<?php echo htmlspecialchars($client['nom']); ?>" required>
                </div>
                <div class="form-group">
                            <label>Catégorie d'usager</label>
                            <select name="id_categorie" class="input-field" required>
                                <option value="" disabled selected>Choisir une catégorie...</option>
                                <option value="1" <?php if($client['num_categ'] == 1) echo 'selected'; ?>>Petits revenus</option>
                                <option value="2" <?php if($client['num_categ'] == 2) echo 'selected'; ?>>Revenu moyen</option>
                                <option value="3" <?php if($client['num_categ'] == 3) echo 'selected'; ?>>Gros revenus</option>
                                <option value="4" <?php if($client['num_categ'] == 4) echo 'selected'; ?>>Visiteurs</option>                             
                            </select>
                        </div>

                <div class="form-group">
                    <label>Caution (€)</label>
                    <input type="number" name="caution" class="input-field" value="<?php echo htmlspecialchars($client['caution']); ?>" required>
                </div>

                <div class="form-group">
                            <label>Date de la carte</label>
                            <input type="date" name="date_carte" class="input-field" value="<?php echo htmlspecialchars($client['date_carte']); ?>" required>
                        </div>

                <div class="flex gap-4">
                    <button type="submit" class="btn-primary">Enregistrer les modifications</button>
                    <a href="../index.php" class="btn-secondary">Annuler</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>