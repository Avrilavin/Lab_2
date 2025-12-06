import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../widgets/movie_list_item.dart';
import '../widgets/new_movie.dart';

class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  List<Movie> movies = [
    Movie(title: "Інтерстеллар", rating: 8.6, genre: "Наукова Фантастика"),
    Movie(title: "Джокер", rating: 8.4, genre: "Триллер"),
    Movie(title: "Сам удома", rating: 7.6, genre: "Комедія"),
    Movie(title: "Емоджі Муві", rating: 3.2, genre: "Анімація"),
    Movie(title: "Аватар 2", rating: 7.8, genre: "Фантастика"),
  ];

  void _openMovieModal({Movie? movie}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return NewMovie(
          movie: movie,
          onSave: (movieData) {
            setState(() {
              if (movie == null) {
                movies.add(movieData);
              } else {
                final index = movies.indexWhere((m) => m.id == movieData.id);
                if (index != -1) {
                  movies[index] = movieData;
                }
              }
            });
          },
        );
      },
    );
  }

  void _removeMovie(int index) {
    final movieToRemove = movies[index];

    setState(() {
      movies.removeAt(index);
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${movieToRemove.title} видалено.'),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'UNDO',
          textColor: Colors.amber,
          onPressed: () {
            setState(() {
              movies.insert(index, movieToRemove);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Список фільмів'),
        centerTitle: true,
        backgroundColor: Colors.indigo.shade100,
        actions: [
          IconButton(
            onPressed: () => _openMovieModal(),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: movies.isEmpty
          ? const Center(child: Text("Немає фільмів. Додайте перший!"))
          : ListView.builder(
              itemCount: movies.length,
              itemBuilder: (context, index) {
                final movie = movies[index];

                return Dismissible(
                  key: ValueKey(movie.id),
                  background: Container(
                    color: Colors.red.shade400,
                    margin: const EdgeInsets.symmetric(
                      vertical: 6,
                      horizontal: 10,
                    ),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(
                      Icons.delete,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  direction: DismissDirection.endToStart,
                  onDismissed: (direction) {
                    _removeMovie(index);
                  },
                  child: MovieListItem(
                    movie: movie,
                    onTap: () => _openMovieModal(movie: movie),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openMovieModal(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
