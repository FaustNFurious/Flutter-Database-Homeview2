class Movie {

  // Attributi
  final int? id;
  final String title;
  final int duration;
  final String plot;
  final int year;

  // Costruttore
  Movie({
    this.id,
    required this.title,
    required this.duration,
    required this.plot,
    required this.year,
  });

  // Metodo per creare un oggetto Movie da una mappa
  Map<String, dynamic> toMap() {
    final map = {
      'title': title,
      'duration': duration,
      'plot': plot,
      'year': year,
    };

    if (id != null) {
      map['id'] = id as Object;
    }

    return map;
  }

  // Metodo per recuperare una mappa e creare un oggetto Movie
  factory Movie.fromMap(Map<String, dynamic> map) {
    return Movie(
      id: map['id'],
      title: map['title'],
      duration: map['duration'],
      plot: map['plot'],
      year: map['year'],
    );
  }

}