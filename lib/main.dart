import 'package:flutter/material.dart';
import 'modeles/DbManager.dart';
import 'services/utilisateur_service.dart';
import 'services/note_service.dart';

void main() async {
   WidgetsFlutterBinding.ensureInitialized();
  await DatabaseManager.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Connexion',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 179, 48, 109)),
      ),
       home: const PageConnexion(),
    );
  }
}

class PageConnexion extends StatefulWidget {
  const PageConnexion({super.key});

  @override
  State<PageConnexion> createState() => _PageConnexionState();
}

class _PageConnexionState extends State<PageConnexion> {
  final _nomController = TextEditingController();
  final _passController = TextEditingController();

  @override
  void dispose() {
    _nomController.dispose();
    _passController.dispose();
    super.dispose();
}

  Future<void> _connexion() async {
    if (_nomController.text.isEmpty || _passController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Veuillez remplir tous les champs')),
    );
       return;
   }

    final result = await UtilisateurService.login(
      _nomController.text,
      _passController.text,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(result['message'])),
    );

    if (result['success']) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => PageNote(utilId: result['utilId']),
      ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Connexion', 
      style: TextStyle(color: Colors.white)),
      centerTitle: true,
        backgroundColor: Colors.pink ),
        
      body:Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.lock, size: 80, color: Colors.pink),
            const SizedBox(height: 20),
            TextFormField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: 'Nom d’utilisateur',
              labelStyle: TextStyle(fontWeight: FontWeight.w800, fontSize: 20),),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _passController,
              decoration: const InputDecoration(labelText: 'Mot de passe',
              labelStyle: TextStyle(fontWeight: FontWeight.w800, fontSize: 20),),
              obscureText: true,
            ),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _connexion,
                child: const Text('Se connecter', style: TextStyle(fontSize: 22),),

                 style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white, ),
              ),
           ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PageInscription()),
                );
              },
              child: const Text('Créer un compte'),
            ),
          ],
        ),
      ),
    );
  }
}

// Page de création de compte

class PageInscription extends StatefulWidget {
  const PageInscription({super.key});

  @override
  State<PageInscription> createState() => _PageInscriptionState();
}

class _PageInscriptionState extends State<PageInscription> {
  final _nomController = TextEditingController();
  final _passController = TextEditingController();

  @override
  void dispose() {
    _nomController.dispose();
    _passController.dispose();
    super.dispose();
}

  Future<void> _inscrire() async {
    final result = await UtilisateurService.enrg(
      _nomController.text,
      _passController.text,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(result['message'])),
    );

    if (result['success']) {
      Navigator.pop(context); // Retourne à la page de connexion
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Créer un compte',
      style: TextStyle(color: Colors.white)),
      centerTitle: true,
        backgroundColor: Colors.pink,
        ),
        
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.account_circle_rounded, size: 80, color: Colors.pink),
            const SizedBox(height: 20),

            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: 'Nom d’utilisateur',
               labelStyle: TextStyle(fontWeight: FontWeight.w800, fontSize: 20),),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _passController,
              decoration: const InputDecoration(labelText: 'Mot de passe',
               labelStyle: TextStyle(fontWeight: FontWeight.w800, fontSize: 20),),
              obscureText: true,
            ),
            const SizedBox(height: 20),
             SizedBox(
                width: double.infinity,
                height: 50,
               child: ElevatedButton(
                  onPressed: _inscrire,
                 child: const Text('S’inscrire',style: TextStyle(fontSize: 22),),

                 style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white, ),
                ),
             ),    
          ],
        ),
      ),
    );
  }
}

 // Page de notes

class PageNote extends StatefulWidget {
  final int utilId; 

  const PageNote({super.key, required this.utilId});

  @override
  State<PageNote> createState() => _PageNoteState();
}

class _PageNoteState extends State<PageNote> {
  List<Map<String, dynamic>> _notes = [];
  final TextEditingController _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _chargerNotes();
  }

  Future<void> _chargerNotes() async {
    final notes = await NoteService.getNotes(widget.utilId);
    setState(() {
      _notes = notes;
    });
  }

  Future<void> _ajouterNote() async {
    if (_noteController.text.isEmpty) return;

    await NoteService.addNote(widget.utilId, _noteController.text);
    _noteController.clear();
    _chargerNotes();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Note ajoutée')),
    );
  }

  Future<void> _supprimerNote(int id) async {
    await NoteService.deleteNote(id);
    _chargerNotes();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Note supprimée')),
    );
  }

  Future<void> _modifierNoteDialog(Map<String, dynamic> note) async {
    final TextEditingController editController =
        TextEditingController(text: note['note']);

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Modifier la note'),
        content: TextField(
          controller: editController,
          decoration: const InputDecoration(
            labelText: 'Nouvelle note',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () async {
              await NoteService.updateNote(note['id'], editController.text);
              Navigator.pop(context);
              _chargerNotes();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Note mise à jour')),
              );
            },
            child: const Text('Enregistrer'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF2F8),
      appBar: AppBar(
        title: const Text('Mes notes',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.pink,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            tooltip: 'Rafraîchir',
            onPressed: _chargerNotes,
          ),
        ],
      ),
      body: Column(
        children: [
                       // Champ de saisie
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _noteController,
                    decoration: const InputDecoration(
                      labelText: 'Saisir une note',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _ajouterNote,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,
                    foregroundColor: Colors.white,
                  ),
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),

          // Liste de notes
          Expanded(
            child: _notes.isEmpty
                ? const Center(
                    child: Text(
                      "Aucune note pour l'instant",
                      style: TextStyle(fontSize: 18, color: Colors.black54),
                    ),
                  )
                : ListView.builder(
                    itemCount: _notes.length,
                    itemBuilder: (context, index) {
                      final note = _notes[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                          shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          title: Text(
                            note['note'],
                            style: const TextStyle(fontSize: 18),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.pink),
                                onPressed: () => _modifierNoteDialog(note),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete,
                                    color: Colors.redAccent),
                                onPressed: () => _supprimerNote(note['id']),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }
}



