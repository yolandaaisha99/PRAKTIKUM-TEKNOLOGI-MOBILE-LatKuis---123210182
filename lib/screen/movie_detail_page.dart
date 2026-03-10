import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import 'package:url_launcher/url_launcher.dart';

class MovieDetailPage extends StatelessWidget {
  final MovieModel movie;

  const MovieDetailPage({super.key, required this.movie});

  void openWikipedia() async {
    final Uri url = Uri.parse(movie.movieUrl);

    if (!await launchUrl(url)) {
      throw Exception("Tidak bisa membuka link");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.network(movie.imgUrl, height: 300)),

            const SizedBox(height: 20),

            Text(
              movie.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text("Year: ${movie.year}"),
            Text("Genre: ${movie.genre}"),
            Text("Director: ${movie.director}"),

            const SizedBox(height: 10),

            Text("Casts: ${movie.casts.join(", ")}"),

            const SizedBox(height: 10),

            Text("Rating: ⭐${movie.rating}"),

            const SizedBox(height: 20),

            const Text(
              "Synopsis",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(movie.synopsis),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: openWikipedia,
              child: const Text("Buka Wikipedia"),
            ),
          ],
        ),
      ),
    );
  }
}
