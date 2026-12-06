# Projet-final

## Fonctionnalités principales

- **Tableau de bord (Accueil)** :
  - Salutation personnalisée avec avatar dynamique.
  - Suivi interactif de l'**hydratation** (`+0,25 L` par pression) et du **podomètre** (`+500 pas` par pression) avec barres de progression en temps réel.
  - Affichage du **Conseil du jour** avec accès rapide aux articles.
- **Bibliothèque Bien-être (Recherche & Lecture)** :
  - Barre de recherche instantanée par mot-clé et filtrage par catégorie (*Tous*, *Sommeil*, *Sport*, *Stress*, *Nutrition*).
  - Écran de lecture détaillé avec gestion des articles favoris (*"J'ai aimé cet article"*).
- **Gestion des mesures de santé (CRUD complet)** :
  - **Création** : Formulaire dédié (`+`) pour enregistrer le **Poids** (`kg`), la **Tension** (`mmHg`) ou la **Glycémie** (`g/L`) avec sélecteur de date et note personnalisée.
  - **Lecture** : Historique chronologique filtré par type de mesure.
  - **Modification & Suppression** : Édition ou suppression directe de n'importe quelle mesure enregistrée.
- **Mon Évolution (Visualisation graphique)** :
  - Courbe d'évolution interactive générée avec la bibliothèque `fl_chart`.
  - Calcul automatique de la **moyenne** et comparaison avec l'**objectif cible**.
- **Coach Vita (Assistant conversationnel)** :
  - Interface de messagerie interactive répondant aux questions liées au sommeil, à l'hydratation, au poids, au sport et à la gestion du stress.
  - Historique des échanges sauvegardé localement avec option de réinitialisation.
- **Profil & Paramètres** :
  - Personnalisation des informations personnelles et des objectifs quotidiens (*Mes Objectifs*).
  - Bascule instantanée entre le **thème clair** et le **mode sombre** (`ThemeMode.dark`).
 
  - 
