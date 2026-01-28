import 'package:examen_semestre_1/infosutilisateur.dart';

class Calculsnotes {
    static Map<String, dynamic> calculateStats(List<Infos> listeUtilisateurs) {
        if (listeUtilisateurs.isEmpty) {
            return {'count': 0, 'sum': 0.0, 'average': 0.0, 'min': 0.0, 'max': 0.0};
        }

        final List<double> notes = [];
        for (final info in listeUtilisateurs) {
            final dynamic value = info.notefinale;
            if (value is double) {
                notes.add(value);
            } else if (value is String) {
                final parsed = double.tryParse(value);
                if (parsed != null) notes.add(parsed);
            }
        }

        if (notes.isEmpty) {
            return {'count': 0, 'sum': 0.0, 'average': 0.0, 'min': 0.0, 'max': 0.0};
        }

        final sum = notes.reduce((a, b) => a + b);
        final average = sum / notes.length;
        final min = notes.reduce((a, b) => a < b ? a : b);
        final max = notes.reduce((a, b) => a > b ? a : b);

        return {
            'count': notes.length,
            'sum': sum,
            'average': average,
            'min': min,
            'max': max,
        };
    }
}