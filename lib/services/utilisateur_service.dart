import '../modeles/DbManager.dart';

class UtilisateurService {

  // Enregistrement d'un utilisateur
  static Future<Map<String, dynamic>> enrg(String nomUtil, String motpass) async {
    final db = await DatabaseManager.db;

      // Vérifie si le nom d'utilisateur existe déjà
      final existingUser = await db.query(
        'utilisateurs',
        where: 'nomUtil = ?',
        whereArgs: [nomUtil],
      );

      if (existingUser.isNotEmpty) {
        return {
          'success': false,
          'message': 'Le nom d’utilisateur "$nomUtil" existe déjà.'
        };
      }

      // Sinon, insère le nouvel utilisateur
      final id = await db.insert('utilisateurs', {
        'nomUtil': nomUtil,
        'motpass': motpass,
      });

      return {
        'success': true,
        'message': 'Utilisateur enregistré avec succès.',
        'utilId': id,
      };
  }

  // 🔑 Connexion d'un utilisateur
  static Future<Map<String, dynamic>> login(String nomUtil, String motpass) async {
    final db = await DatabaseManager.db;

    final res = await db.query(
      'utilisateurs',
      where: 'nomUtil = ? AND motpass = ?',
      whereArgs: [nomUtil, motpass],
    );

    if (res.isNotEmpty) {
      return {
        'success': true,
        'message': 'Connexion réussie.',
        'utilId': res.first['id'],
      };
    }

    return {
      'success': false,
      'message': 'Nom d’utilisateur ou mot de passe incorrect.',
      'utilId': null,
    };
  }
}
