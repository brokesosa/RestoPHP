<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - RestoPHP</title>
    <script type="module" src="http://localhost:5173/@vite/client"></script>
    <link rel="stylesheet" href="http://localhost:5173/src/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body class="antialiased">

    <nav class="navbar">
        <div class="container-xl flex justify-between items-center">
            <div class="flex items-center gap-3">
                <i class="fa-solid fa-utensils text-2xl text-orange-500"></i>
                <h1 class="text-xl font-bold tracking-tight">Resto<span class="text-orange-500">PHP</span></h1>
            </div>
            <span class="text-sm font-medium text-slate-500 italic">Gestion des Usagers</span>
        </div>
    </nav>

    <main class="container-xl py-8">
        <div class="grid grid-cols-1 lg:grid-cols-12 gap-8">
            
            <aside class="lg:col-span-4">
                <div class="card p-6">
                    <h2 class="section-title">
                        <i class="fa-solid fa-user-plus mr-2"></i>
                        Inscrire un usager
                    </h2>
                    
                    <form action="src/traitement.php" method="POST" class="space-y-5">
                        <div class="form-group">
                            <label>Nom complet</label>
                            <input type="text" name="nom" class="input-field" placeholder="ex: Martin Durand" required>
                        </div>

                        <div class="form-group">
                            <label>Catégorie d'usager</label>
                            <select name="id_categorie" class="input-field" required>
                                <option value="" disabled selected>Choisir une catégorie...</option>
                                <option value="1">Petits revenus</option>
                                <option value="2">Revenu moyen</option>
                                <option value="3">Gros revenus</option>
                                <option value="4">Visiteurs</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Caution (€)</label>
                            <input type="number" step="1" min="0" name="caution" class="input-field" placeholder="ex : 10" required>
                        </div>

                        <div class="form-group">
                            <label>Date de la carte</label>
                            <input type="date" name="date_carte" class="input-field" required>
                        </div>

                        <button type="submit" class="btn-primary">
                            Valider l'inscription
                        </button>
                    </form>
                </div>
                <div class="card p-6 mt-8">
                    <h2 class="section-title ">
                        <i class="fa-solid fa-trash-can mr-2 text-500"></i>
                        Usagers supprimés
                    </h2>
                    
                    <div class="overflow-x-auto">
                        <table class="w-full text-left border-collapse">
                            <thead>
                                <tr class="bg-transparent">
                                    <th class="th-style">N° Carte</th>
                                    <th class="th-style">Nom</th>
                                    <th class="th-style">Catégorie</th>
                                    <th class="th-style">Caution</th>
                                    <th class="th-style">Date carte</th>    
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100">
                             <?php
                             require_once 'src/connexion.php';
                            $sql = "SELECT archives.*, categorie.lib_categ AS nom_categorie
                                    FROM archives
                                    INNER JOIN categorie ON archives.num_categ = categorie.num_categ";
                            $result = mysqli_query($connexion, $sql);

                            if (!$result) {
                              echo "<tr><td colspan='6' class='td-style text-red-500'>Erreur : " . htmlspecialchars(mysqli_error($connexion)) . "</td></tr>";
                            } else {
   
                                while ($ligne = mysqli_fetch_assoc($result)) {
                                 $num = $ligne['num_carte'];

                                 echo "<tr class='bg-red-300'>";
                                 echo "<td class='td-style font-mono text-red-600'>C" . htmlspecialchars($num) . "</td>";
                                 echo "<td class='td-style'>" . htmlspecialchars($ligne['nom']) . "</td>";
                                 echo "<td class='td-style'>" . htmlspecialchars($ligne['nom_categorie']) . "</td>";
                                 echo "<td class='td-style '>" . htmlspecialchars($ligne['caution']) . " €</td>";
                                 echo "<td class='td-style '>" . htmlspecialchars($ligne['date_carte']) . "</td>";
                                    echo "</tr>";
                                }
                            }
                            ?>                          
                                </tbody>


                        </table>
                    </div>
                </div>
            </aside>

            

            <section class="lg:col-span-8">
                <div class="card overflow-hidden">
                    <div class="p-5 border-b border-slate-100 flex justify-between items-center bg-white/80">
                        <h3 class="font-bold text-slate-800">Liste des inscrits</h3>
                        <form method="GET" action="" class="flex items-center gap-2">
                                <div class="relative">
                                 <i class="fa-solid fa-magnifying-glass absolute left-3 top-1/2 -translate-y-1/2 text-slate-400 text-sm"></i>
                                    <input type="text" name="chercher" 
                                          placeholder="Chercher un nom..." 
                                          value="<?php echo isset($_GET['chercher']) ? htmlspecialchars($_GET['chercher']) : ''; ?>"
                                          class="input-field py-2 pl-10 text-sm w-64 focus:ring-orange-500/10 focus:border-orange-500/50">
                             </div>
                              <button type="submit" class="btn-primary py-2 px-4 text-sm">Filtrer</button>
                               <?php if(isset($_GET['chercher'])): ?>
                                  <a href="index.php" class="text-xs text-slate-400 hover:text-orange-500 underline">Effacer</a>
                                <?php endif; ?>
                         </form>
                        <?php
                        require_once 'src/connexion.php';
                        $sql_total = "SELECT COUNT(*) as total FROM client";
                        $res_total = mysqli_query($connexion, $sql_total);
                        $total = ($res_total) ? mysqli_fetch_assoc($res_total)['total'] : 0;
                        ?>
                        <span class="badge-info">
                            <?php echo $total; ?> usagers inscrits
                        </span>
                    </div>

                    <div class="overflow-x-auto">
                        <table class="w-full text-left border-collapse">
                            <thead>
                                <tr class="bg-transparent">
                                    <th class="th-style">N° Carte</th>
                                    <th class="th-style">Nom</th>
                                    <th class="th-style">Catégorie</th>
                                    <th class="th-style">Caution</th>
                                    <th class="th-style">Date carte</th>
                                    <th class="th-style text-right">Actions</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100">
                             <?php

                            $chercher = isset($_GET['chercher']) ? htmlspecialchars($_GET['chercher']) : '';


                            $sql = "SELECT client.*, categorie.lib_categ AS nom_categorie
                                    FROM client
                                    INNER JOIN categorie ON client.num_categ = categorie.num_categ";


                            if (!empty($chercher)) {
                                $sql .= " WHERE client.nom LIKE '%$chercher%'";
                            }

                            $sql .= " ORDER BY client.num_carte DESC";

                            $result = mysqli_query($connexion, $sql);

                            if (!$result) {
                              echo "<tr><td colspan='6' class='td-style text-red-500'>Erreur : " . htmlspecialchars(mysqli_error($connexion)) . "</td></tr>";
                            } else {
   
                                while ($ligne = mysqli_fetch_assoc($result)) {
                                 $num = $ligne['num_carte'];
                                 $suppr = "src/suppression.php?num_carte=" . $num;
                                 $modif = "src/modifier.php?num_carte=" . $num;

                                 echo "<tr class='hover:bg-white/60 transition'>";
                                 echo "<td class='td-style font-mono text-blue-600'>C" . htmlspecialchars($num) . "</td>";
                                 echo "<td class='td-style'>" . htmlspecialchars($ligne['nom']) . "</td>";
                                 echo "<td class='td-style'>" . htmlspecialchars($ligne['nom_categorie']) . "</td>";
                                 echo "<td class='td-style'>" . htmlspecialchars($ligne['caution']) . " €</td>";
                                 echo "<td class='td-style'>" . htmlspecialchars($ligne['date_carte']) . "</td>";
                                 echo "<td class='td-style text-right'>
                                         <div class='flex justify-end gap-2'>
                                             <a href='" . $modif . "' class='action-btn edit-btn' title='Modifier'>
                                                  <i class='fa-solid fa-pen'></i>
                                               </a>
                                              <a href='" . $suppr . "' class='action-btn delete-btn' title='Supprimer' onclick=\"return confirm('Supprimer cet usager ?');\">
                                                  <i class='fa-solid fa-trash'></i>
                                             </a>
                                           </div>
                                       </td>";
                                    echo "</tr>";
                                }
                            }
                            ?>                          
                                </tbody>


                        </table>
                    </div>
                </div>
            </section>
        </div>
    </main>
</body>
</html>