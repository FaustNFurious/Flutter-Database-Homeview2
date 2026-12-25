import 'package:homeview/viewmodels/movie_view_model.dart';
import 'package:homeview/views/components/movie_form_dialog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {

    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        context.read<MovieViewModel>().fetchMovies();
      }
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('Movie Collection'),
        centerTitle: true,
      ),
      body: Consumer<MovieViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (viewModel.movies.isEmpty) {
            return const Center(
              child: Text('Non hai inserito alcun film', textAlign: TextAlign.center, style: TextStyle(fontSize: 24)),
            );
          }

          return const Text('Lista Film');
        }
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context, 
            builder: (_) => MovieFormDialog());
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}