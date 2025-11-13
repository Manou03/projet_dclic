class Note {
  final int? id;
  final int utilId;
  final String note;

  Note({this.id, required this.utilId, required this.note});
  
    Map<String, dynamic> toMap() => {
      'id': id,
      'utilId': utilId,
      'note': note,
   
  };

  static Note fromMap(Map<String, dynamic> map) => Note (
      id: map['id'],
      utilId: map['utilId'],
      note: map['note'],
  );
}