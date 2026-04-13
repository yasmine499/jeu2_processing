//-------------------objets principaux du jeu---------------------
Dice monDice ;
Card maCard;
Grid maGrid;
Player player;
// ------------------gestion des ecran-------------------------
int etat=0;
//-----------------------gestion du dé----------------------
boolean diceRolling=false;//nous permet de savoir si le dé bouge ou pas
int tempsDebutDice ;
//---------------------gestion de la partie-------------------
boolean gagne = false;
boolean perdu = false;
int regleActive = 0;
int tempsDebutNiveau;
int vies = 3;
//-----------------variable des regles---------------
boolean mursVisibles = true;
boolean piegesVisibles = false;
int debutRegle4 = 0 ;
int tempsLimite = 10000;
int dernierChangementSortie = 0;



void setup() {
  size(800, 800);
  monDice = new Dice();
  maCard = new Card();
  maGrid = new Grid();
  player = new Player();
}

void draw() {
  //------------------ecran d'acceuil--------------------------
  if (etat == 0) {
    for (int i = 0; i < height; i++) {
      float inter = map(i, 0, height, 0, 1);
      color c = lerpColor(color(100, 180, 255), color(0, 50, 150), inter);
      stroke(c);
      line(0, i, width, i);
    }
    // --------------Affichage du titre principal du jeu-----------------
    textSize(100);
    textAlign(CENTER);
    text("Jeu du hasard", width/2, height/8);
    textSize(30);
    fill(255);
    text("Appuie sur le dé pour commencer", width/2, height/4);
    // -----------------bouton pour lancer le jeu-------------
    rectMode(CENTER);
    fill(137);
    rect(monDice.x, monDice.y, monDice.t, monDice.t);
    fill(0);
    textSize(20);
    textAlign(CENTER);
    text("click ", monDice.x, monDice.y-20);
    text(" on the ", monDice.x, monDice.y);
    text(" dice", monDice.x, monDice.y+20);
  } // ---------------ecran de presentation des regles-----------------
  else if (etat == 1) {
    background(134, 207, 190);
    monDice.dessiner();
    //----------------------animation du dé ------------
    if (diceRolling == true ) {
      if (millis() - tempsDebutDice < 2000) {

        monDice.valeur = int(random(1, 7));
      } else {
        diceRolling = false;
      }
    } else {
      frameRate(60);
      //--------------animation et affichage de la carte-----------
      maCard.agrandir();
      maCard.changerRegle(monDice.valeur);
      maCard.dessiner();
      monDice.dessiner();
      //--------------le bouton start------------------------
      if (maCard.txfirst>=maCard.tx) {
        maCard.dessinerBouton();
      }
    }
  }//-------------------partie en cours--------------------------
  else if (etat == 2) {
    //------ Regle 1 : les murs disparaissent apres quelques secondes---
    if (regleActive == 1) {
      if (millis() - tempsDebutNiveau > 5000) {
        mursVisibles = false;
      }
    }
    
    //------------affichage de la grille et du joueur------------
    maGrid.dessiner();
    player.dessiner();
    //---------------afficher les vies-----------
    fill(0);
    textSize(30);
    textAlign(RIGHT, TOP);
    text("Vies : " + vies, width - 20, 20);
    //------- Regle 4 : les pieges deviennent invisibles apres quelques secondes
    if (regleActive == 4 && millis() - debutRegle4 >2000) {
      piegesVisibles = false;
    }
    //---------------verification de la victoire-------------------
    if (player.aGagne()) {
      gagne =true;
    }
    if (gagne) {
      etat = 3;
    }
    if (perdu) {
      etat=3;
    }
    // --------Regle 5 : le joueur doit finir le labyrinthe avant la fin du temps
    if (regleActive == 5 ) {
      if (millis() - tempsDebutNiveau > tempsLimite) {
        perdu = true;
      }
      //--------calcul et affichage du temps restant--------------------
      int tempsRestant =(tempsLimite - (millis() - tempsDebutNiveau))/1000;
      fill(0);
      textSize(30);
      textAlign(LEFT, TOP);
      text("Temps : " + tempsRestant, 20, 20);
    }
    //---------- Regle 6 : la sortie change de place toutes les 3 secondes
    if (regleActive==6) {
      if (millis() - dernierChangementSortie > 3000) {
        // enlever ancienne sortie
        for (int i =0; i < maGrid.rows; i++) {
          for (int j =0; j < maGrid.cols; j++) {
            if (maGrid.grille[i][j] == 2 ) {
              maGrid.grille[i][j] = 0;
            }
          }
        }
        //------------ créer nouvelle sortie aléatoire------------
        boolean placeTrouvee = false;

        while (!placeTrouvee) {
          int l = int(random(1, maGrid.rows - 1));
          int c = int(random(1, maGrid.cols - 1));

          if (maGrid.grille[l][c] == 0) {
            maGrid.grille[l][c] = 2;
            placeTrouvee = true;
          }
        }

        //------------------- reset timer-----------------
        dernierChangementSortie = millis();
      }
    }
  }
  //------------------ecran de fin de partie--------------------------
  else if (etat == 3) {
    background(0);
    if (gagne) {

      fill(0, 255, 0);
      textSize(60);
      textAlign(CENTER, CENTER);
      text("GAGNÉ !", width/2, height/2 - 100);
    }
    if (perdu) {

      fill(255, 0, 0);
      textSize(60);
      textAlign(CENTER, CENTER);
      text("PERDU", width/2, height/2 - 100);
    }
    rectMode(CENTER);
    fill(255);
    rect(width/2, height/2, width/4, height/8);

    fill(0);
    textAlign(CENTER, CENTER);
    textSize(28);
    text("REPLAY", width/2, height/2);
  }
}


void mousePressed() {
  //------------click pour tourner le dé----------------
  if (etat == 0) {
    if (mouseX>monDice.x-monDice.t/2 && mouseX<monDice.x+monDice.t/2 && mouseY>monDice.y-monDice.t/2 && mouseY<monDice.y+monDice.t/2) {
      frameRate(7);
      diceRolling = true;
      tempsDebutDice = millis();

      etat = 1;
    }
  }
  //----------------le click pour lancer la partie-------------
  if (etat == 1 && !diceRolling) {
    if (mouseX > maCard.boutonX - maCard.boutonLargeur/2 &&
      mouseX < maCard.boutonX + maCard.boutonLargeur/2 &&
      mouseY > maCard.boutonY - maCard.boutonHauteur/2 &&
      mouseY < maCard.boutonY + maCard.boutonHauteur/2) {
      //------------------initialisation de la pertie-----------------
      regleActive = monDice.valeur;
      tempsDebutNiveau = millis();
      gagne =false;
      perdu =false;
      vies = 3 ;
      piegesVisibles =false;
      mursVisibles = true;
      maGrid = new Grid();
      player = new Player();
      etat = 2;
      //-----------intialisation regle piege---------------
      if (regleActive == 4 ) {
        debutRegle4 = millis();
        piegesVisibles =true;
      }
      //------------------intialisation porte instable--------------
      if (regleActive == 6) {
        dernierChangementSortie = millis();
      }
    }
  }
  //-----------------le click pour replay--------------------
  if (etat == 3) {
    if (mouseX > width/2 - width/8 &&
      mouseX < width/2 + width/8 &&
      mouseY > height/2 - height/16 &&
      mouseY <height/2 + height/16) {
      etat = 0;
      gagne = false;
      perdu = false;
      piegesVisibles = false;
      mursVisibles = true;
      diceRolling = false;
      monDice.valeur = int(random(1, 7));
    }
  }
}//----------------gerer les deplacement du joueur-----------
void keyPressed() {
  if (etat == 2 && !gagne && !perdu) {
    if (keyCode == UP) {
      player.deplacer(-1, 0);
    } else if (keyCode == DOWN) {
      player.deplacer(1, 0);
    } else if (keyCode == LEFT) {
      player.deplacer(0, -1);
    } else if (keyCode == RIGHT) {
      player.deplacer(0, 1);
    }
  }
}
