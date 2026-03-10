import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import 'movie_detail_page.dart';

class MovieListPage extends StatelessWidget {
  const MovieListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Film")),

      body: ListView.builder(
        itemCount: movieList.length,
        itemBuilder: (context, index) {
          final movie = movieList[index];

          return Card(
            margin: const EdgeInsets.all(10),

            child: ListTile(
              leading: Image.network(
                movie.imgUrl,
                width: 50,
                fit: BoxFit.cover,
              ),

              title: Text(movie.title),

              subtitle: Text(
                "${movie.year} • ${movie.genre} • ${movie.rating}",
              ),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MovieDetailPage(movie: movie),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
