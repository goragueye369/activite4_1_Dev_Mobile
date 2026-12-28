import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MonAppli());
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Magazine',
      debugShowCheckedModeBanner: false,
      home: pageAccueil(),
    );
  }
}

class pageAccueil extends StatelessWidget {
  const pageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        centerTitle: true,
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Image principale
          const Image(
            image: AssetImage('assets/images/magazineInfo.jpg'),
            width: double.infinity,
            fit: BoxFit.fitWidth,
          ),
          // Barre rose
          Container(height: 5, color: Colors.pink),
          const PartieTitre(),
          const PartieTexte(),
          const PartieIcone(),
          const PartieJaime(),
          const Expanded(child: PartieRubrique()),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Widget 1 : Titre principal et sous-titre
// ─────────────────────────────────────────────
class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Bienvenue au Magazine Infos',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 2),
          Text(
            'Votre magazine numérique, votre source d\'inspiration',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Widget 2 : Paragraphe descriptif
// ─────────────────────────────────────────────
class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Text(
        'Magazine Infos est bien plus qu\'un simple magazine '
        'd\'informations. C\'est votre passerelle vers le monde, une '
        'source inestimable de connaissances et d\'actualités '
        'soigneusement sélectionnées pour vous éclairer sur les '
        'enjeux mondiaux, la culture, la science, là, et voir même le '
        'divertissement (le jeux).',
        style: TextStyle(
          fontSize: 13,
          color: Colors.black87,
          height: 1.5,
        ),
        textAlign: TextAlign.left,
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Widget 3 : Icônes d'actions (TEL, MAIL, PARTAGE)
// ─────────────────────────────────────────────
class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _ActionIcone(
            icone: Icons.phone,
            label: 'TEL',
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Appel en cours...')),
            ),
          ),
          _ActionIcone(
            icone: Icons.mail_outline,
            label: 'MAIL',
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Ouvrir le mail...')),
            ),
          ),
          _ActionIcone(
            icone: Icons.share,
            label: 'PARTAGE',
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Partage en cours...')),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionIcone extends StatelessWidget {
  final IconData icone;
  final String label;
  final VoidCallback onTap;

  const _ActionIcone({
    required this.icone,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icone, color: Colors.pink, size: 28),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.pink,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Widget 4 : Deux rubriques côte à côte (v4.2 - avec titres)
// ─────────────────────────────────────────────
class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
      child: Row(
        children: const [
          Expanded(
            child: _CarteRubrique(
              image: 'assets/images/rubrique_societe.jpg',
              titre: 'Société',
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: _CarteRubrique(
              image: 'assets/images/rubrique_culture.jpg',
              titre: 'Culture',
            ),
          ),
        ],
      ),
    );
  }
}

class _CarteRubrique extends StatelessWidget {
  final String image;
  final String titre;

  const _CarteRubrique({required this.image, required this.titre});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Stack(
        children: [
          Image.asset(
            image,
            height: 110,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              color: Colors.black54,
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Text(
                titre,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Widget 5 : Bouton J'aime (v4.2 - nouveau)
// ─────────────────────────────────────────────
class PartieJaime extends StatefulWidget {
  const PartieJaime({super.key});

  @override
  State<PartieJaime> createState() => _PartieJaimeState();
}

class _PartieJaimeState extends State<PartieJaime> {
  int _likes = 0;
  bool _liked = false;

  void _toggleLike() {
    setState(() {
      _liked = !_liked;
      _likes += _liked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          GestureDetector(
            onTap: _toggleLike,
            child: Icon(
              _liked ? Icons.favorite : Icons.favorite_border,
              color: Colors.pink,
              size: 26,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            '$_likes J\'aime',
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
