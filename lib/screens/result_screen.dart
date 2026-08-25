import 'package:flutter/material.dart';
import '../data/questions_data.dart';

class ResultsScreen extends StatelessWidget {
  final Map<int, int> answers;
  final String teamName; // <--- Nuevo Parámetro

  const ResultsScreen({
    super.key,
    required this.answers,
    this.teamName = 'Tu equipo', // Valor Por Defecto Si Viene Vacío
  });

  /// Calcula El Promedio De Puntaje Por Cada Módulo
  Map<String, double> _calculateModuleScores() {
    final Map<String, List<int>> moduleValues = {};

    for (var question in teamCoachQuestions) {
      final score = answers[question.id] ?? 0;
      moduleValues.putIfAbsent(question.module, () => []).add(score);
    }

    final Map<String, double> moduleAverages = {};
    moduleValues.forEach((module, scores) {
      final double avg = scores.reduce((a, b) => a + b) / scores.length;
      moduleAverages[module] = double.parse(avg.toStringAsFixed(1));
    });

    return moduleAverages;
  }

  /// Calcula El Puntaje Total En Porcentaje (0% - 100%)
  double _calculateOverallPercentage() {
    if (answers.isEmpty) return 0;
    final totalScore = answers.values.reduce((a, b) => a + b);
    final maxPossible = teamCoachQuestions.length * 5;
    return (totalScore / maxPossible) * 100;
  }

  /// Genera Una Nota/Retroalimentación Según El Puntaje Obtenido Por Módulo
  String _getModuleNote(double score) {
    if (score >= 4.5) {
      return 'Fortaleza destacada: El equipo muestra un excelente desempeño en esta área.';
    } else if (score >= 3.5) {
      return 'Buen nivel: Área funcional, con pequeñas oportunidades de mejora puntual.';
    } else if (score >= 2.5) {
      return 'En riesgo: Se observan inconsistencias que podrían afectar el rendimiento.';
    } else {
      return 'Área crítica: Requiere intervención prioritaria y plan de acción inmediato.';
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF1E293B);
    const accentColor = Color(0xFF2563EB);
    const backgroundColor = Color(0xFFF8FAFC);

    final moduleScores = _calculateModuleScores();
    final overallPercentage = _calculateOverallPercentage();
    final displayName = teamName.trim().isEmpty ? 'Tu Equipo' : teamName.trim();

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          'Diagnóstico: $displayName',
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
            color: primaryColor,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
        iconTheme: const IconThemeData(color: primaryColor),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tarjeta Global Con El Nombre Del Equipo
            _buildOverallCard(
              displayName,
              overallPercentage,
              primaryColor,
              accentColor,
            ),
            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Desglose Por Módulos',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: primaryColor,
                  ),
                ),
                Text(
                  '$displayName',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Tarjetas De Módulos
            ...moduleScores.entries.map((entry) {
              return _buildModuleProgressCard(
                entry.key,
                entry.value,
                primaryColor,
                accentColor,
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildOverallCard(
    String team,
    double percentage,
    Color primary,
    Color accent,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            'Salud General De $team',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${percentage.toStringAsFixed(1)}%',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            percentage >= 75
                ? '¡$team Demuestra un alto nivel de madurez y cohesión!'
                : percentage >= 50
                ? '$team Es un equipo funcional, pero con áreas claves para optimizar.'
                : 'Atención necesaria en $team: Existen oportunidades importantes de mejora.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModuleProgressCard(
    String moduleName,
    double score,
    Color primary,
    Color accent,
  ) {
    final double progress = score / 5.0;
    final String note = _getModuleNote(score);

    Color progressColor;
    if (score >= 4.0) {
      progressColor = const Color(0xFF22C55E);
    } else if (score >= 3.0) {
      progressColor = accent;
    } else {
      progressColor = const Color(0xFFF97316);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  moduleName,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: primary,
                  ),
                ),
              ),
              Text(
                '$score / 5.0',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: progressColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: const Color(0xFFF1F5F9),
              valueColor: AlwaysStoppedAnimation<Color>(progressColor),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.info_outline_rounded,
                size: 15,
                color: Color(0xFF64748B),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  note,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF64748B),
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
