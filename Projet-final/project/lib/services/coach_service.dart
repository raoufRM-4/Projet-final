class CoachService {
  static String getReply(String userMessage) {
    final text = userMessage.toLowerCase();

    if (text.contains('dormir') || text.contains('sommeil') || text.contains('fatigue')) {
      return 'Je comprends. Voici 3 conseils simples pour améliorer votre sommeil :\n'
          '1. Couchez-vous à heure fixe\n'
          '2. Évitez les écrans 1 h avant\n'
          '3. Gardez la chambre fraîche';
    } else if (text.contains('eau') || text.contains('boire') || text.contains('hydrat')) {
      return 'Bien s\'hydrater est essentiel ! Essayez de boire un grand verre d\'eau maintenant et gardez une bouteille près de vous pour atteindre votre objectif de 2 L.';
    } else if (text.contains('poids') || text.contains('maigrir') || text.contains('kilo')) {
      return 'Votre courbe de poids évolue dans le bon sens ! Continuez à enregistrer vos mesures régulièrement le matin à jeun pour un suivi précis.';
    } else if (text.contains('stress') || text.contains('anxieux') || text.contains('calme')) {
      return 'Prenez 2 minutes pour respirer profondément : inspirez pendant 5 secondes, puis expirez lentement pendant 5 secondes. Vous pouvez aussi consulter nos articles dans l\'onglet Recherche.';
    } else if (text.contains('sport') || text.contains('pas') || text.contains('marcher')) {
      return 'Une marche rapide de 20 à 30 minutes aujourd\'hui vous aidera à atteindre votre objectif de pas et à booster votre énergie !';
    } else if (text.contains('merci')) {
      return 'Avec grand plaisir ! Je suis là si vous avez d\'autres questions sur votre bien-être. 💚';
    }

    return 'Merci pour votre message ! N\'hésitez pas à me poser une question sur votre sommeil, votre hydratation, votre poids ou la gestion du stress.';
  }
}