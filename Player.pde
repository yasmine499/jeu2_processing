class Player {
  //------------joueur----------
  int ligne;
  int colonne;
  //-------place de deprt-------------------
  Player() {
    ligne = 1;
    colonne = 1;
  }
  //----------afficher le jouer-----------
  void dessiner() {
    fill(0, 0, 255);
    int px = maGrid.x + colonne * maGrid.tailleCase;
    int py = maGrid.y + ligne * maGrid.tailleCase;
    rect(px, py, maGrid.tailleCase/2, maGrid.tailleCase/2);
  }
  //--------------deplacer le joueur
 void deplacer(int dLigne, int dColonne) {

  int nouvelleLigne = ligne + dLigne;
  int nouvelleColonne = colonne + dColonne;

  // 🔒 sécurité hors grille
  if (nouvelleLigne < 0 || nouvelleLigne >= maGrid.rows ||
      nouvelleColonne < 0 || nouvelleColonne >= maGrid.cols) {
    return;
  }

  int caseCible = maGrid.grille[nouvelleLigne][nouvelleColonne];

  // 🚧 collision mur
  if (caseCible == 1) {

    if (regleActive == 1 && !mursVisibles) {
      vies--;

      if (vies <= 0) {
        perdu = true;
      }
    }

    return;
  }

  // ❌ case cassée (regle 2)
  if (caseCible == 3) {
    return;
  }

  // ✅ déplacement autorisé
  if (regleActive == 2) {
    maGrid.grille[ligne][colonne] = 3;
  }

  ligne = nouvelleLigne;
  colonne = nouvelleColonne;

  // 🌀 portails
  if (regleActive == 3) {
    for (int k = 0; k < maGrid.nbPortails; k++) {
      if (ligne == maGrid.portailsL[k] && colonne == maGrid.portailsC[k]) {

        int nouveauPortail = k;
        while (nouveauPortail == k) {
          nouveauPortail = int(random(maGrid.nbPortails));
        }

        ligne = maGrid.portailsL[nouveauPortail];
        colonne = maGrid.portailsC[nouveauPortail];
        break;
      }
    }
  }

  // 💀 pièges
  if (regleActive == 4) {
    for (int k = 0; k < maGrid.nbPieges; k++) {
      if (ligne == maGrid.piegesL[k] && colonne == maGrid.piegesC[k]) {
        perdu = true;
        break;
      }
    }
  }
}
  //----------------Verifie si le joueur a atteint la sortie----------
  boolean aGagne() {
    return maGrid.grille[ligne][colonne] == 2;
  }
}
