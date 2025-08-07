import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Showtimes',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: MovieListPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Movie {
  final String title;
  final String genre;
  final String posterUrl;
  final List<String> showtimes;

  Movie({
    required this.title,
    required this.genre,
    required this.posterUrl,
    required this.showtimes,
  });
}

class MovieListPage extends StatelessWidget {
  final List<Movie> movies = [
  Movie(
    title: 'Inception',
    genre: 'Sci‑Fi / Thriller',
    posterUrl: 'https://m.media-amazon.com/images/I/91kFYg4fX3L._AC_SY679_.jpg',
    showtimes: ['12:00 PM', '3:30 PM', '7:00 PM'],
  ),
  Movie(
    title: 'Interstellar',
    genre: 'Adventure / Drama',
    posterUrl: 'https://m.media-amazon.com/images/I/71niXI3lxlL._AC_SY679_.jpg',
    showtimes: ['11:00 AM', '2:45 PM', '6:30 PM'],
  ),
  Movie(
    title: 'The Dark Knight',
    genre: 'Action / Crime',
    posterUrl: 'https://m.media-amazon.com/images/I/51AJC8VZ1tL._AC_SY679_.jpg',
    showtimes: ['10:00 AM', '1:30 PM', '5:00 PM', '8:30 PM'],
  ),
  Movie(
    title: 'Avengers: Endgame',
    genre: 'Action / Sci‑Fi',
    posterUrl: 'https://m.media-amazon.com/images/I/81ai6zx6eXL._AC_SY679_.jpg',
    showtimes: ['9:00 AM', '12:30 PM', '4:00 PM', '7:30 PM'],
  ),
  Movie(
    title: 'Dune: Part Two',
    genre: 'Sci-Fi / Action',
    posterUrl: 'https://m.media-amazon.com/images/I/81t7LvP-R3L._AC_SY679_.jpg',
    showtimes: ['10:15 AM', '1:45 PM', '5:15 PM'],
  ),
  Movie(
    title: 'Oppenheimer',
    genre: 'Drama / History',
    posterUrl: 'https://m.media-amazon.com/images/I/71dZk3oWztL._AC_SY679_.jpg',
    showtimes: ['11:00 AM', '2:30 PM', '6:00 PM'],
  ),
  Movie(
    title: 'Spider-Man: No Way Home',
    genre: 'Action / Superhero',
    posterUrl: 'https://m.media-amazon.com/images/I/81D+KJkO5-L._AC_SY679_.jpg',
    showtimes: ['9:30 AM', '12:15 PM', '3:00 PM', '6:30 PM'],
  ),
];

  @override
  Widget build(BuildContext context) {
    final String today = DateFormat.yMMMMd().format(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            const Text('Movie Showtimes'),
            const SizedBox(height: 4),
            Text(
              'Today: $today',
              style: const TextStyle(fontSize: 14, color: Colors.white70),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: movies.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return MovieCard(movie: movies[index]);
        },
      ),
    );
  }
}

class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Selected: ${movie.title}')),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Movie Poster
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              child: Stack(
                children: [
                  Image.network(
                    movie.posterUrl,
                    width: 100,
                    height: 160,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    width: 100,
                    height: 160,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.4),
                          Colors.transparent,
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  )
                ],
              ),
            ),

            // Movie Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      movie.genre,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: movie.showtimes.map((time) {
                        return Chip(
                          label: Text(time),
                          backgroundColor: Colors.deepPurple.shade100,
                          labelStyle: const TextStyle(
                            fontWeight: FontWeight.w500,
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Booking ${movie.title}')),
                          );
                        },
                        icon: const Icon(Icons.movie_filter_outlined),
                        label: const Text("Book Now"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          textStyle: const TextStyle(fontSize: 14),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}