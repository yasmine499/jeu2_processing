class Card {
  // attributs
  //-------------position et talle de la carte----------
  float x;
  float y;
  float tx;
  float ty;
  float txfirst;
  float tyfirst;
  //-----------------tableaux des regles---------------------
  String[] titres; //toutes les regles
  String[] descriptions;//tous les textes explicatifs
  //--------------texte actuellement affiché sur la carte-----------------
  String titre;//le titre actuel affiché
  String description;//la description actuelle affiché
  //-------------le bouton start-----------------------
  float boutonX;
  float boutonY;
  float boutonLargeur;
  float boutonHauteur;

  // constructeur
  Card() {
    x=monDice.x;
    y=monDice.y;
    txfirst=monDice.t;
    tyfirst=monDice.t;
    tx=width/2;
    ty=height/1.5;

    titres = new String[] {
      "Memoire courte",
      "Sol fragile",
      "Portails",
      "Pieges",
      "Timer",
      "Porte instable"
    };

    descriptions = new String[]  {
      "Le labyrinthe disparait apres 5 secondes",
      "Les cases se cassent apres passage",
      "Certaines cases teleportent",
      "Les pieges apparaissent avec avertissement",
      "Tu dois finir avant la fin du temps",
      "La sortie change de place toutes les 3 secondes"
    };
    boutonX = x;
    boutonY = y + tyfirst/3;
    boutonLargeur = 200;
    boutonHauteur = 60;
  }

  // méthodes
  //----------------afficher la carte avec les titres et les  dicriptions----------
  void dessiner() {
    fill(207, 236, 207);
    rectMode(CENTER);

    rect(x, y, txfirst, tyfirst);
    textAlign(CENTER, TOP);
    fill(0, 139, 139);
    textSize(40);
    text(titre, x, y - tyfirst/3);
    fill(0);
    textSize(20);
    text(description, x, y- tyfirst/6);
  }
  //-----------animation carte-----------------------
  void agrandir() {
    if (txfirst < tx) {
      txfirst+=10;
    }
    if (tyfirst < ty) {
      tyfirst+=10;
    }
  }
  //----------------changer le texte selon la valeur du dé----------
  void changerRegle(int valeur) {
    titre = titres[valeur - 1];
    description = descriptions[valeur - 1];
  }
  //----------------le bouton start------------------
  void dessinerBouton() {
    boutonX = x;
    boutonY = y + tyfirst/3;
    rectMode(CENTER);
    fill(255);
    rect(boutonX, boutonY, boutonLargeur, boutonHauteur);

    fill(0);
    textAlign(CENTER, CENTER);
    textSize(28);
    text("START", boutonX, boutonY);
  }
}
