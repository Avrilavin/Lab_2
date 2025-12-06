import 'package:flutter/material.dart';
import '../models/movie.dart';

class NewMovie extends StatefulWidget {
  final Movie? movie;
  final void Function(Movie movie) onSave;

  const NewMovie({super.key, this.movie, required this.onSave});

  @override
  State<NewMovie> createState() => _NewMovieState();
}

class _NewMovieState extends State<NewMovie> {
  final _titleController = TextEditingController();
  final _ratingController = TextEditingController();

  final List<String> _genres = [
    'Драма',
    'Комедія',
    'Триллер',
    'Бойовик',
    'Фантастика',
    'Наукова Фантастика',
    'Анімація',
    'Кримінальний',
    'Пародія',
  ];
  String _selectedGenre = 'Драма';

  @override
  void initState() {
    super.initState();
    if (widget.movie != null) {
      _titleController.text = widget.movie!.title;
      _ratingController.text = widget.movie!.rating.toString();
      _selectedGenre = widget.movie!.genre;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _ratingController.dispose();
    super.dispose();
  }

  void _submitData() {
    final enteredTitle = _titleController.text;
    final enteredRating = double.tryParse(_ratingController.text);

    // Валідація
    if (enteredTitle.isEmpty ||
        enteredRating == null ||
        enteredRating < 0 ||
        enteredRating > 10) {
      return;
    }

    final savedMovie = Movie(
      id: widget.movie?.id,
      title: enteredTitle,
      rating: enteredRating,
      genre: _selectedGenre,
    );

    widget.onSave(savedMovie);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.movie == null ? 'Додати фільм' : 'Редагувати фільм',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(labelText: 'Назва фільму'),
            textCapitalization: TextCapitalization.sentences,
          ),
          TextField(
            controller: _ratingController,
            decoration: const InputDecoration(
              labelText: 'Рейтинг (0.0 - 10.0)',
            ),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text('Жанр:', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 16),
              DropdownButton<String>(
                value: _genres.contains(_selectedGenre)
                    ? _selectedGenre
                    : _genres.first,
                items: _genres.map((genre) {
                  return DropdownMenuItem(value: genre, child: Text(genre));
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedGenre = value;
                    });
                  }
                },
              ),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: _submitData,
            icon: const Icon(Icons.save),
            label: Text(widget.movie == null ? 'Додати' : 'Зберегти зміни'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
