import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(const BookApp());
}

class BookApp extends StatelessWidget {
  const BookApp({super.key});

  // This widget is the root of your application.
  @override
 Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router, 
      title: 'My Favorite Books',
      theme: ThemeData(primarySwatch: Colors.blue),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> books = const [
    {
      'title': 'Il signore degli anelli',
      'author': 'J.R.R. Tolkien',
      'desc':
          'Epica saga fantasy ambientata nella Terra di Mezzo, in cui un gruppo di eroi intraprende una pericolosa missione per distruggere un anello magico e sconfiggere il male assoluto.',
    },
    {
      'title': '1984',
      'author': 'George Orwell',
      'desc':
          'Romanzo distopico che descrive una società totalitaria in cui lo Stato controlla ogni aspetto della vita, incluso il pensiero, attraverso sorveglianza e propaganda.',
    },
    {
      'title': 'Il trono di Spade',
      'author': 'George R.R. Martin',
      'desc':
          'Primo libro della saga Le Cronache del Ghiaccio e del Fuoco, racconta intrighi politici, lotte di potere e guerre tra nobili famiglie in un mondo fantasy crudo e realistico.',
    },
    {
      'title': 'Harry Potter e la Pietra Filosofale',
      'author': 'J.K. Rowling',
      'desc':
          'Inizio della celebre saga fantasy su un giovane mago che scopre il suo destino frequentando la scuola di magia di Hogwarts.',
    },
    {
      'title': 'Il Codice Da Vinci',
      'author': 'Dan Brown',
      'desc':
          'Thriller che unisce arte, storia e mistero, seguendo una caccia a indizi nascosti in famose opere per svelare un segreto millenario.',
    },
  ];

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites Books'),
        leading: IconButton(
          icon: const Icon(Icons.settings),
          onPressed: () {
            context.go('/settings');
          },
        ),
      ),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(books[index]['title']!),
            subtitle: Text(books[index]['author']!),
            onTap: () {
              context.go('/details', extra: books[index]);
            },
          );
        },
      ),
    );
  }
}

//SCHEDA DETTAGLIO LIBRO
class DetailsPage extends StatelessWidget {
  final Map<String, String> book;

  const DetailsPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book['title']!)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Autore:, ${book['author']}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(book['desc']!, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

//SCHEDA IMPOSTAZIONI
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Impostanzioni')),
      body: const Center(child: Text('Pagina Impostazioni - Work in progress')),
    );
  }
}

//Router
final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
      routes: [
        // Route Impostazioni
        GoRoute(
          path: 'settings',
          builder: (context, state) => const SettingsPage(),
        ),
        // Route Details
        GoRoute(
          path: 'details',
          builder: (context, state) {
            final book = state.extra as Map<String, String>;
            return DetailsPage(book: book);
          },
        ),
      ],
    ),
  ],
);
