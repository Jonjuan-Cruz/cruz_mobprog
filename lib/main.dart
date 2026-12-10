import 'package:flutter/material.dart';

class Movie {
  String title;
  String director;
  int duration;
  int boxOffice;
  bool isTagalog;
  double imdb;
  int rottenTomatoes;

  Movie(
    this.title,
    this.director,
    this.duration,
    this.boxOffice,
    this.isTagalog,
    this.imdb,
    this.rottenTomatoes,
  );

  String language() {
    if (isTagalog) {
      return 'Tagalog';
    } else {
      return 'English';
    }
  }

  String recommendation() {
    if (imdb >= 8.0 && rottenTomatoes >= 90) {
      return 'Highly recommended';
    } else if (imdb >= 7.0 && rottenTomatoes >= 70) {
      return 'Recommended';
    } else {
      return 'Mixed reviews';
    }
  }
}

void main() => runApp(const MovieNightApp());

class MovieNightApp extends StatelessWidget {
  const MovieNightApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Surname's Movie List",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MovieNightPage(),
    );
  }
}

class MovieNightPage extends StatefulWidget {
  const MovieNightPage({super.key});

  @override
  State<MovieNightPage> createState() => _MovieNightPageState();
}

class _MovieNightPageState extends State<MovieNightPage> {
  final List<Movie> watchlist = [
    Movie('A Second Chance', 'Cathy Garcia-Molina', 120, 10, true, 6.8, 70),
    Movie('The Hows of Us', 'Cathy Garcia-Molina', 120, 14, true, 7.0, 72),
    Movie(
      'Spider-Man: Brand New Day',
      'Destin Daniel Cretton',
      145,
      2520,
      false,
      7.9,
      91,
    ),
    Movie(
      'Zootopia 2',
      'Jared Bush and Byron Howard',
      108,
      1870,
      false,
      7.3,
      92,
    ),
  ];

  String query = '';

  List<Movie> get shown {
    if (query.isEmpty) {
      return watchlist;
    }
    return watchlist
        .where((m) => m.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  int get totalBoxOffice {
    int total = 0;
    for (final m in watchlist) {
      total += m.boxOffice;
    }
    return total;
  }

  double get avgDuration {
    if (watchlist.isEmpty) return 0.0;
    int totalMinutes = 0;
    for (final m in watchlist) {
      totalMinutes += m.duration;
    }
    return totalMinutes / watchlist.length;
  }

  Movie? get topGrossing {
    if (watchlist.isEmpty) return null;
    Movie best = watchlist.first;
    for (final m in watchlist) {
      if (m.boxOffice > best.boxOffice) {
        best = m;
      }
    }
    return best;
  }

  @override
  Widget build(BuildContext context) {
    final Movie? highest = topGrossing;

    return Scaffold(
      appBar: AppBar(title: const Text("Surname's Movie List")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Search a movie by title',
                hintText: 'Type a title, e.g. The Hows of Us',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
            ),
          ),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Total box office: \$${totalBoxOffice}M'),
                  Text(
                    'Average duration: ${avgDuration.toStringAsFixed(1)} min',
                  ),
                  Text('Highest grossing: ${highest?.title ?? "N/A"}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: shown.isEmpty
                ? const Center(child: Text('No movie matches your search.'))
                : ListView.builder(
                    itemCount: shown.length,
                    itemBuilder: (context, index) {
                      final m = shown[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      m.title,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text('${m.director}  •  ${m.duration} min'),
                                    Text(
                                      '${m.language()}  •  Box office: \$${m.boxOffice}M',
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Chip(label: Text(m.recommendation())),
                                  Text('IMDb ${m.imdb.toStringAsFixed(1)}'),
                                  Text('RT ${m.rottenTomatoes}%'),
                                ],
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
}