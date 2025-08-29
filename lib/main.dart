import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled/components/core/widgets/search_bar.dart';
import 'package:untitled/components/filter_block/filter_block_grid.dart';
import 'package:untitled/page_topics/topic_page.dart';
import 'package:untitled/page_topics/widgets/topics_custom_search_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        title: 'Namer App',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.limeAccent),
        ),
        home: const TopicPage(),
      ),
    );
  }
}

// classe que aglomera os alteradores de estado possíveis da tela principal.
class MyAppState extends ChangeNotifier {
  // trecho responsável pelo método do botão Next, da tela principal.
  var current = WordPair.random();
  void getNext() {
    current = WordPair.random();
    notifyListeners();
  }

  // trecho responsável por adicionar uma palavra aleatória à lista
  // de favoritos.
  var favorites = <WordPair>{};
  void toggleFavorites() {
    if (favorites.contains(current)) {
      favorites.remove(current);
    }

    favorites.add(current);
    notifyListeners();
  }
}

// classe responsável pelo widget que renderiza toda a tela principal e as
// e as telas restantes da aplicação.
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // variavel que recebe o estado do index.
  var setIndex = 2;

  @override
  Widget build(BuildContext context) {
    // switch case que determina, com base na variável setIndex, qual a pagina
    // ou widget da aplicação deve ser renderizada ("Home" ou "Favorites").
    Widget page;
    switch (setIndex) {
      case 0:
        page = const GeneratorPage();
        break;
      case 1:
        page = const FavoritesPage();
        break;
      case 2: 
        page = const TopicPage();
        break;
      default:
        throw UnimplementedError('no widget for $setIndex');
    }

    return LayoutBuilder(builder: (context, constraints) {
      return Scaffold(
        body: Row(
          children: [
            SafeArea(
                child: NavigationRail(
              extended: false,
              destinations: const [
                NavigationRailDestination(
                    icon: Icon(Icons.home), label: Text('Home')),
                NavigationRailDestination(
                    icon: Icon(Icons.favorite), label: Text('Favorites')),
                NavigationRailDestination(icon: Icon(Icons.topic), label: Text('Tópicos')),
              ],
              selectedIndex: setIndex,
              onDestinationSelected: (value) {
                setState(() {
                  setIndex = value;
                });
              },
            )),
            Expanded(
                child: Container(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: page,
            ))
          ],
        ),
      );
    });
  }
}


// classe responsável por renderizar o widget que possui os botões
// "Next" e "Favorite" e alinhar com o widget da palavra aleatória (BigCard).
class GeneratorPage extends StatelessWidget {
  const GeneratorPage({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();
    var pair = appState.current;
    IconData icon;

    if (appState.favorites.contains(pair)) {
      icon = Icons.favorite;
    } else {
      icon = Icons.favorite_border;
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BigCard(pair: pair),
          const SizedBox(
            height: 15,
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  appState.toggleFavorites();
                },
                icon: Icon(icon),
                label: const Text('Like'),
              ),
              const SizedBox(
                width: 15,
              ),
              ElevatedButton(
                  onPressed: () {
                    appState.getNext();
                  },
                  child: const Text('Next')),
            ],
          )
        ],
      ),
    );
  }
}

// classe responsável por renderizar o widget do par de palavras.
class BigCard extends StatelessWidget {
  const BigCard({
    super.key,
    required this.pair,
  });

  final WordPair pair;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final styleText = theme.textTheme.displayMedium!.copyWith(
      color: theme.colorScheme.onPrimary,
    );

    return Card(
      color: theme.colorScheme.primary,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SizedBox(
          height: 50,
          width: 210,
          child: Center(
            child: Text(
              pair.asLowerCase,
              style: styleText,
              semanticsLabel: '${pair.first} ${pair.second}',
            ),
          ),
        ),
      ),
    );
  }
}

// classe responsável por renderizar o widget da página de favoritos.
class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final styleText = theme.textTheme.displayMedium!.copyWith(
      color: theme.colorScheme.onTertiary,
    );

    var appState = context.watch<MyAppState>();
    var listOfWordsPair = appState.favorites;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SizedBox(
          width: 250,
          child: Center(
            child: Column(

              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var favs in listOfWordsPair)
                  Text(
                    favs.asLowerCase,
                    style: styleText,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


