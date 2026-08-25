import '../models/diagnostic.dart';

class DiagnosticEvaluator {
  static List<DiagnosticResult> evaluate(Map<int, int> responses) {
    List<DiagnosticResult> results = [];

    // Helper interno para calificar rangos
    DiagnosticResult createModuleResult({
      required String moduleName,
      required int questionId,
      required String theory,
      required String criticalInterp,
      required String criticalRecom,
      required String favorableInterp,
      required String favorableRecom,
    }) {
      int score = responses[questionId] ?? 3;
      double pct = (score / 5.0) * 100;
      String category;
      String interp;
      String recom;

      if (pct < 50) {
        category = "Área Crítica";
        interp = criticalInterp;
        recom = criticalRecom;
      } else if (pct < 75) {
        category = "En Desarrollo";
        interp =
            "El área presenta avances, pero requiere estandarización e impulso.";
        recom = "Reforzar el seguimiento periódico y la alineación del equipo.";
      } else {
        category = "Fortaleza";
        interp = favorableInterp;
        recom = favorableRecom;
      }

      return DiagnosticResult(
        moduleName: moduleName,
        scorePercentage: pct,
        category: category,
        interpretation: interp,
        recommendation: recom,
        theoryBasis: theory,
      );
    }

    // 1. Necesidades y Motivación
    results.add(
      createModuleResult(
        moduleName: "1. Necesidades y motivación",
        questionId: 1,
        theory: "Factores de Herzberg / Expectativas de Vroom",
        criticalInterp:
            "Percepción de insatisfacción o falta de reconocimiento sobre el esfuerzo.",
        criticalRecom:
            "Implementar un plan de reconocimiento y revisar factores higiénicos (sueldo, entorno laboral).",
        favorableInterp:
            "Alta motivación intrínseca y percepción justa del reconocimiento.",
        favorableRecom:
            "Mantener los incentivos y promover la superación académica/personal.",
      ),
    );

    // 2. Dinámica del Grupo
    results.add(
      createModuleResult(
        moduleName: "2. Dinámica del grupo",
        questionId: 2,
        theory: "Etapas de Tuckman / Cohesión e interrelación",
        criticalInterp:
            "Conflictos no resueltos que paralizan el avance (Etapa de cuestionamiento/Storming).",
        criticalRecom:
            "Aplicar dinámicas de integración y clarificar roles para transitar a la etapa de normatividad.",
        favorableInterp:
            "El equipo demuestra madurez y cohesión en la resolución de problemas.",
        favorableRecom:
            "Consolidar el sentido de pertenencia y conciencia grupal.",
      ),
    );

    // 3. Comunicación
    results.add(
      createModuleResult(
        moduleName: "3. Comunicación",
        questionId: 3,
        theory: "Flujos de comunicación (Ascendente, Descendente, Lateral)",
        criticalInterp:
            "Presencia de barreras o temores para expresar ideas hacia la dirección.",
        criticalRecom:
            "Establecer canales formales de comunicación ascendente sin represalias (ej. buzón de voz, reuniones 1 a 1).",
        favorableInterp:
            "Flujo transparente y bidireccional de la información.",
        favorableRecom:
            "Documentar acuerdos y asegurar que la comunicación informal no distorsione metas.",
      ),
    );

    // 4. Liderazgo
    results.add(
      createModuleResult(
        moduleName: "4. Liderazgo",
        questionId: 4,
        theory: "Grid Gerencial / Empowerment",
        criticalInterp:
            "Tendencia al liderazgo autocrático con escasa delegación.",
        criticalRecom:
            "Implementar progresivamente estrategias de Empowerment otorgando mayor autonomía.",
        favorableInterp:
            "Estilo participativo con confianza orientada a los resultados y personas.",
        favorableRecom:
            "Promover el coaching directivo para delegar proyectos de mayor responsabilidad.",
      ),
    );

    // 5. Manejo de Grupos
    results.add(
      createModuleResult(
        moduleName: "5. Manejo de Grupos",
        questionId: 5,
        theory:
            "Técnicas grupales (Debate dirigido, Focus Group, Role-Playing)",
        criticalInterp:
            "Escasa intervención estructurada para abordar la dinámica grupal.",
        criticalRecom:
            "Realizar un Focus Group o sesión de Role-Playing para desbloquear tensiones internas.",
        favorableInterp:
            "Uso continuo de herramientas de análisis y retroalimentación interactiva.",
        favorableRecom:
            "Variar las técnicas (ej. debates dirigidos) para evitar la monotonía.",
      ),
    );

    // 6. Clima Laboral
    results.add(
      createModuleResult(
        moduleName: "6. Clima laboral",
        questionId: 6,
        theory: "Confianza y colaboración Organizacional",
        criticalInterp:
            "Ambiente con bajo nivel de confianza interpersonal o temor al desacuerdo.",
        criticalRecom:
            "Desarrollar actividades recreativas y foros abiertos de integración.",
        favorableInterp: "Clima favorable caracterizado por el apoyo mutuo.",
        favorableRecom:
            "Proteger el clima positivo mediante evaluaciones periódicas.",
      ),
    );

    // 7. Equipo de Alto Rendimiento
    results.add(
      createModuleResult(
        moduleName: "7. Equipo de alto rendimiento",
        questionId: 7,
        theory:
            "Interdependencia y autocorrección de equipos de alto rendimiento",
        criticalInterp:
            "Alta dependencia del líder para corregir errores o medir metas.",
        criticalRecom:
            "Capacitar al equipo en indicadores de auto-medición y reuniones de retrospectiva.",
        favorableInterp:
            "Elevada interdependencia, autoevaluación continua y orientación a la excelencia.",
        favorableRecom:
            "Fomentar la innovación y mantener la conciencia de equipo.",
      ),
    );

    return results;
  }
}
