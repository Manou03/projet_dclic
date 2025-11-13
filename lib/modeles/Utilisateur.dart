class Utilisateur {
  final int? id;
  final String nomUtil;
  final String motpass;


  Utilisateur({this.id, required this.nomUtil, required this.motpass});

  Map<String, dynamic> toMap() => {
    'id': id,
    'nomUtil': nomUtil,
    'motpass': motpass,
  };

  static Utilisateur fromMap(Map<String, dynamic> map) => Utilisateur(
    id: map['id'] as int?,
    nomUtil: map['nomUtil'] as String,
    motpass: map['motpass'] as String,
  );
}
