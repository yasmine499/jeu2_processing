class Grid {
  //initialisation
  //---------dimension de la grille-----------
  int cols;
  int rows;
  int tailleCase;
  //---------position de depart de la grille
  int x;
  int y;
  //--------tableau de case
  //----  0 =chemin, 1 = mur , 2 = sortie, 3 = case fragile cassé-------
  int[][] grille;
  //------------tableaux des portails-----------------
  int[] portailsL;
  int[] portailsC;
  int nbPortails;
  //------------tableaux des pieges-----------------
  int[] piegesL;
  int[] piegesC;
  int nbPieges;
  //constructeur
  Grid() {
    tailleCase = 40;
    cols = width/tailleCase;
    rows =height/tailleCase;

    x = tailleCase/2;
    y = tailleCase/2;
    grille = new int[rows][cols];
    //----les murs autour et aleatoires------------------
    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < cols; j++) {
        if (i == 0 || i == rows-1 || j == 0 || j == cols-1) {
          grille[i][j] = 1; // murs autour
        } else {
          if (random(1) < 0.35) {
            grille[i][j] = 1; // mur random
          } else {
            grille[i][j] = 0; // chemin
          }
        }
      }
    }
    //entrée
    grille[1][1] = 0;
    grille[1][2] = 0;
    grille[2][1] = 0;
    //sortie
    grille[rows-2][cols-2] = 2;
    grille[rows-2][cols-3] = 0;
    grille[rows-3][cols-2] = 0;

    //chemin garentie
    int i = 1;
    int j = 1;

    while (i < rows-2 && j < cols-2) {

      grille[i][j] = 0;

      if (random(1) < 0.5 && j < cols-2) {
        j++;
      } else if (i < rows-2) {
        i++;
      }
    }
    //---------les portails sur les case libre----------
    nbPortails = 5;
    portailsL = new int[nbPortails] ;
    portailsC = new int[nbPortails] ;

    for (int k = 0; k<nbPortails; k++) {
      boolean positionValide = false;

      while (!positionValide) {
        int l = int(random(1, rows-1));
        int c = int(random(1, cols-1));

        if (grille[l][c] == 0 && !(l == 1 && c==1) && !(l == rows - 2 && c == cols -2 )) {
          boolean dejaPris = false;

          for (int m = 0; m<k; m++) {
            if (portailsL[m] == l && portailsC[m] == c ) {
              dejaPris = true;
            }
          }
          if (!dejaPris) {
            portailsL[k] = l;
            portailsC[k] = c;
            positionValide = true;
          }
        }
      }
    }
    //-------------pieges sur case libre------------
    nbPieges = 10;
    piegesL = new int[nbPieges] ;
    piegesC = new int[nbPieges] ;

    for (int k = 0; k<nbPieges; k++) {
      boolean positionValide = false;

      while (!positionValide) {
        int l = int(random(1, rows-1));
        int c = int(random(1, cols-1));

        if (grille[l][c] == 0 && !(l == 1 && c==1) && !(l == rows - 2 && c == cols -2 )) {
          boolean dejaPris = false;

          for (int m = 0; m<k; m++) {
            if (piegesL[m] == l && piegesC[m] == c ) {
              dejaPris = true;
            }
          }
          if (!dejaPris) {
            piegesL[k] = l;
            piegesC[k] = c;
            positionValide = true;
          }
        }
      }
    }
  }
  //--------------case selon la regle ------------------
  void dessiner() {

    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < cols; j++) {

        int px = x + j * tailleCase;
        int py = y + i * tailleCase;

        boolean estUnPortail = false;
        for (int k = 0; k<nbPortails; k++) {
          if (i == portailsL[k] && j == portailsC[k]) {
            estUnPortail =true;
          }
        }
        boolean estUnPiege = false;
        for (int k = 0; k<nbPieges; k++) {
          if (i == piegesL[k] && j == piegesC[k]) {
            estUnPiege =true;
          }
        }

        if (grille[i][j] == 1) { // mur
          if (mursVisibles) {
            fill(60); //mur visible
          } else {
            fill(240); //mur invisible
          }
        } else if (grille[i][j] == 2) {
          fill(0, 255, 0); // sortie
        } else if (grille[i][j] == 3 ) {
          fill(150, 100, 100);
        } else if (estUnPortail && regleActive == 3) {
          fill(240);
        } else if (estUnPiege && piegesVisibles && regleActive == 4) {
          fill(255, 100, 100);
        } else {
          fill(240);   // sol
        }

        rect(px, py, tailleCase, tailleCase);
      }
    }
  }
}
