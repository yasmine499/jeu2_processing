class Dice {
  // attributs
  //---------------position et taille du dé--------------
  float x;//le x du centre du dé
  float y;//le y du centre du dé
  float t;//la taille du dé
  //----------------apparence du dé--------------------
  color couleur;//couleur du dé
  color ccercle ;//la couleur des cercles dans le dé
  float tcercle ;//la taille des cercles dans le dé
  //-----------------valeur------------
  int valeur;
  //-------------position des points dans le dé--------------
  float gauche ;
  float droite ;
  float haut ;
  float bas ;
  // constructeur
  Dice() {
    x=width/2;
    y=height/2;
    t=width/10;
    couleur=color(255);
    valeur =int(random(1, 7));
    ccercle=color(0);
    tcercle=t/8;
    //----------calculs des positions des points
    gauche = x - t/4;
    droite = x + t/4;
    haut = y - t/4;
    bas = y + t/4;
  }

  // méthodes
  //------------Dessine le de et affiche les points selon sa valeur----
  void dessiner() {
    rectMode(CENTER);
    fill(couleur);
    rect(x, y, t, t);
    fill(ccercle);
    if (valeur == 1) {
      circle(x, y, tcercle);
    } else if (valeur == 2) {
      circle(gauche, haut, tcercle);
      circle(droite, bas, tcercle);
    } else if (valeur == 3) {
      circle(gauche, haut, tcercle);
      circle(x, y, tcercle);
      circle(droite, bas, tcercle);
    } else if (valeur == 4) {
      circle(gauche, haut, tcercle);
      circle(droite, haut, tcercle);
      circle(gauche, bas, tcercle);
      circle(droite, bas, tcercle);
    } else if (valeur == 5) {
      circle(gauche, haut, tcercle);
      circle(droite, haut, tcercle);
      circle(x, y, tcercle);
      circle(gauche, bas, tcercle);
      circle(droite, bas, tcercle);
    } else if (valeur == 6) {
      circle(gauche, haut, tcercle);
      circle(gauche, y, tcercle);
      circle(gauche, bas, tcercle);
      circle(droite, haut, tcercle);
      circle(droite, y, tcercle);
      circle(droite, bas, tcercle);
    }
  }
}
