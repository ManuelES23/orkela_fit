// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Orkela Fit';

  @override
  String get navHome => 'Inicio';

  @override
  String get navPlan => 'Plan';

  @override
  String get navTrain => 'Entrenar';

  @override
  String get navHistory => 'Historial';

  @override
  String get navProfile => 'Perfil';

  @override
  String get onboardingWelcome => 'Bienvenido a Orkela Fit';

  @override
  String get onboardingWelcomeDesc => 'Tu companero de entrenamiento personal. Configuremos tu perfil para crear el plan perfecto para ti.';

  @override
  String get onboardingStart => 'Comenzar';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingBack => 'Atras';

  @override
  String get onboardingFinish => 'Finalizar';

  @override
  String get profileName => 'Nombre';

  @override
  String get profileAge => 'Edad';

  @override
  String get profileWeight => 'Peso (kg)';

  @override
  String get profileHeight => 'Altura (cm)';

  @override
  String get profileGender => 'Genero';

  @override
  String get profileGenderMale => 'Masculino';

  @override
  String get profileGenderFemale => 'Femenino';

  @override
  String get profileGenderOther => 'Otro';

  @override
  String get goalTitle => 'Cual es tu objetivo?';

  @override
  String get goalLoseWeight => 'Bajar de peso';

  @override
  String get goalLoseWeightDesc => 'Quemar grasa y reducir peso corporal con cardio y entrenamiento de altas repeticiones';

  @override
  String get goalGainMuscle => 'Ganar musculo';

  @override
  String get goalGainMuscleDesc => 'Construir masa muscular con sobrecarga progresiva y entrenamiento de hipertrofia';

  @override
  String get goalMaintain => 'Mantener';

  @override
  String get goalMaintainDesc => 'Mantener tu nivel actual de condicion fisica con rutinas equilibradas';

  @override
  String get locationTitle => 'Donde entrenas?';

  @override
  String get locationHome => 'Casa';

  @override
  String get locationHomeDesc => 'Entrenamiento con mancuernas, barra Z, peso corporal';

  @override
  String get locationGym => 'Gimnasio';

  @override
  String get locationGymDesc => 'Acceso completo a maquinas, barras y equipo';

  @override
  String get muscleGroupTitle => 'Que zonas quieres entrenar?';

  @override
  String get muscleGroupFullBody => 'Cuerpo completo';

  @override
  String get muscleGroupSelectAreas => 'Seleccionar zonas especificas';

  @override
  String get levelTitle => 'Nivel de experiencia';

  @override
  String get levelBeginner => 'Principiante';

  @override
  String get levelBeginnerDesc => 'Menos de 6 meses entrenando';

  @override
  String get levelIntermediate => 'Intermedio';

  @override
  String get levelIntermediateDesc => 'De 6 meses a 2 anos entrenando';

  @override
  String get levelAdvanced => 'Avanzado';

  @override
  String get levelAdvancedDesc => 'Mas de 2 anos de entrenamiento constante';

  @override
  String get daysPerWeekTitle => 'Cuantos dias por semana?';

  @override
  String daysPerWeek(int count) {
    return '$count dias';
  }

  @override
  String get trainingPlan => 'Plan de Entrenamiento';

  @override
  String get generatePlan => 'Generar Plan';

  @override
  String get regeneratePlan => 'Regenerar Plan';

  @override
  String get currentPlan => 'Plan Actual';

  @override
  String get noPlanYet => 'Aun no tienes un plan. Genera uno basado en tu perfil!';

  @override
  String planDay(int number) {
    return 'Dia $number';
  }

  @override
  String get exercises => 'Ejercicios';

  @override
  String exerciseSets(int count) {
    return '$count series';
  }

  @override
  String exerciseReps(int count) {
    return '$count reps';
  }

  @override
  String exerciseRest(int seconds) {
    return '${seconds}s descanso';
  }

  @override
  String get exerciseDuration => 'Tiempo';

  @override
  String exerciseDurationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String exerciseWeight(double weight) {
    return '$weight kg';
  }

  @override
  String get workout => 'Entrenamiento';

  @override
  String get startWorkout => 'Iniciar Entrenamiento';

  @override
  String get finishWorkout => 'Finalizar Entrenamiento';

  @override
  String get workoutInProgress => 'Entrenamiento en curso';

  @override
  String get workoutComplete => 'Entrenamiento completado!';

  @override
  String workoutDuration(int minutes) {
    return 'Duracion: $minutes min';
  }

  @override
  String get restTimer => 'Temporizador de Descanso';

  @override
  String get skipRest => 'Saltar Descanso';

  @override
  String setComplete(int current, int total) {
    return 'Serie $current de $total';
  }

  @override
  String get history => 'Historial';

  @override
  String get noWorkoutsYet => 'Aun no hay entrenamientos. Comienza tu primera sesion!';

  @override
  String get workoutsThisWeek => 'Esta semana';

  @override
  String get workoutsThisMonth => 'Este mes';

  @override
  String sessionDuration(int minutes) {
    return '$minutes min';
  }

  @override
  String setsLogged(int count) {
    return '$count series';
  }

  @override
  String get sessionDetails => 'Detalles de Sesion';

  @override
  String get noSessionsOnDate => 'Sin sesiones en esta fecha';

  @override
  String get stats => 'Estadisticas';

  @override
  String get totalWorkouts => 'Total de Entrenamientos';

  @override
  String get currentStreak => 'Racha Actual';

  @override
  String get totalVolume => 'Volumen Total';

  @override
  String get weeklyProgress => 'Progreso Semanal';

  @override
  String get avgDuration => 'Duracion Prom.';

  @override
  String get volumeUnit => 'kg';

  @override
  String get daysUnit => 'dias';

  @override
  String get minUnit => 'min';

  @override
  String get noStatsYet => 'Completa tu primer entrenamiento para ver estadisticas';

  @override
  String get last4Weeks => 'Ultimas 4 Semanas';

  @override
  String get workoutsPerWeek => 'Entrenamientos por Semana';

  @override
  String weekAbbr(int number) {
    return 'S$number';
  }

  @override
  String get settings => 'Ajustes';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsNotifications => 'Notificaciones';

  @override
  String get settingsNotificationsEnabled => 'Activadas';

  @override
  String get settingsNotificationsTime => 'Hora del recordatorio';

  @override
  String get settingsNotificationsDays => 'Dias de entrenamiento';

  @override
  String get profile => 'Perfil';

  @override
  String get editProfile => 'Editar Perfil';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get error => 'Error';

  @override
  String get retry => 'Reintentar';

  @override
  String get loading => 'Cargando...';

  @override
  String get notificationTitle => 'Hora de entrenar!';

  @override
  String notificationBody(String dayName) {
    return 'Hoy toca: $dayName';
  }

  @override
  String get muscle_chest => 'Pecho';

  @override
  String get muscle_back => 'Espalda';

  @override
  String get muscle_shoulders => 'Hombros';

  @override
  String get muscle_biceps => 'Biceps';

  @override
  String get muscle_triceps => 'Triceps';

  @override
  String get muscle_legs => 'Piernas';

  @override
  String get muscle_abs => 'Abdomen';

  @override
  String get muscle_glutes => 'Gluteos';

  @override
  String get ex_flat_bench_press => 'Press de Banca Plano';

  @override
  String get ex_flat_bench_press_desc => 'Acuestate en un banco plano y empuja la barra hacia arriba. Manten los pies firmes en el suelo y la espalda ligeramente arqueada.';

  @override
  String get ex_incline_bench_press => 'Press de Banca Inclinado';

  @override
  String get ex_incline_bench_press_desc => 'Empuja la barra en un banco inclinado a 30-45 grados. Trabaja la parte superior del pecho.';

  @override
  String get ex_decline_bench_press => 'Press de Banca Declinado';

  @override
  String get ex_decline_bench_press_desc => 'Empuja la barra en un banco declinado. Trabaja las fibras inferiores del pecho.';

  @override
  String get ex_dumbbell_chest_press => 'Press de Pecho con Mancuernas';

  @override
  String get ex_dumbbell_chest_press_desc => 'Acuestate en una superficie plana y empuja las mancuernas hacia arriba. Permite mayor rango de movimiento.';

  @override
  String get ex_incline_dumbbell_press => 'Press Inclinado con Mancuernas';

  @override
  String get ex_incline_dumbbell_press_desc => 'Empuja mancuernas en un banco inclinado. Trabaja pecho superior con movimiento independiente de brazos.';

  @override
  String get ex_dumbbell_flyes => 'Aperturas con Mancuernas';

  @override
  String get ex_dumbbell_flyes_desc => 'Acuestate y abre los brazos con mancuernas, luego junta las manos sobre el pecho.';

  @override
  String get ex_cable_crossover => 'Cruce de Cables';

  @override
  String get ex_cable_crossover_desc => 'De pie entre las estaciones de cable, lleva las asas juntas frente a tu pecho.';

  @override
  String get ex_push_ups => 'Flexiones';

  @override
  String get ex_push_ups_desc => 'Ejercicio clasico con peso corporal. Manten el cuerpo recto y baja el pecho al suelo.';

  @override
  String get ex_wide_push_ups => 'Flexiones Abiertas';

  @override
  String get ex_wide_push_ups_desc => 'Flexiones con manos mas separadas que el ancho de hombros. Mayor activacion del pecho.';

  @override
  String get ex_diamond_push_ups => 'Flexiones Diamante';

  @override
  String get ex_diamond_push_ups_desc => 'Flexiones con las manos juntas formando un diamante. Trabaja pecho interno y triceps.';

  @override
  String get ex_chest_dips => 'Fondos para Pecho';

  @override
  String get ex_chest_dips_desc => 'Inclinate hacia adelante en barras paralelas y baja. Enfatiza la parte inferior del pecho.';

  @override
  String get ex_pec_deck => 'Pec Deck';

  @override
  String get ex_pec_deck_desc => 'Sientate en la maquina pec deck y junta las almohadillas frente a tu pecho.';

  @override
  String get ex_wall_push_ups => 'Flexiones en Pared';

  @override
  String get ex_wall_push_ups_desc => 'De pie frente a una pared, coloca las manos a la altura de los hombros y empuja tu cuerpo. Perfecto para principiantes.';

  @override
  String get ex_knee_push_ups => 'Flexiones de Rodillas';

  @override
  String get ex_knee_push_ups_desc => 'Flexiones con las rodillas apoyadas en el suelo. Reduce el peso corporal para facilitar el movimiento a principiantes.';

  @override
  String get ex_incline_push_ups => 'Flexiones Inclinadas';

  @override
  String get ex_incline_push_ups_desc => 'Flexiones con las manos en una superficie elevada como un banco o silla. Mas facil que las flexiones normales.';

  @override
  String get ex_pull_ups => 'Dominadas';

  @override
  String get ex_pull_ups_desc => 'Cuelgate de una barra con agarre prono. Sube hasta que tu barbilla pase la barra.';

  @override
  String get ex_chin_ups => 'Dominadas Supinas';

  @override
  String get ex_chin_ups_desc => 'Cuelgate de una barra con agarre supino. Sube. Tambien trabaja biceps.';

  @override
  String get ex_lat_pulldown => 'Jalon al Pecho';

  @override
  String get ex_lat_pulldown_desc => 'Sientate en la maquina de jalon y lleva la barra al pecho con agarre amplio.';

  @override
  String get ex_barbell_row => 'Remo con Barra';

  @override
  String get ex_barbell_row_desc => 'Inclinate hacia adelante con espalda recta y rema la barra hacia la parte baja del pecho.';

  @override
  String get ex_dumbbell_row => 'Remo con Mancuerna';

  @override
  String get ex_dumbbell_row_desc => 'Coloca una rodilla en el banco y rema la mancuerna hacia la cadera. Trabaja un lado a la vez.';

  @override
  String get ex_seated_cable_row => 'Remo en Cable Sentado';

  @override
  String get ex_seated_cable_row_desc => 'Sientate en la maquina de remo con cable y lleva el asa hacia tu abdomen.';

  @override
  String get ex_t_bar_row => 'Remo en T';

  @override
  String get ex_t_bar_row_desc => 'Coloca la barra entre tus piernas y rema el peso hacia el pecho. Desarrolla grosor en la espalda.';

  @override
  String get ex_face_pulls => 'Face Pulls';

  @override
  String get ex_face_pulls_desc => 'Tira del accesorio de cuerda hacia tu cara con los codos altos. Excelente para deltoides posterior y postura.';

  @override
  String get ex_deadlift => 'Peso Muerto';

  @override
  String get ex_deadlift_desc => 'De pie con pies al ancho de cadera, agarra la barra y levanta extendiendo caderas y rodillas. Ejercicio compuesto de cuerpo completo.';

  @override
  String get ex_superman => 'Superman';

  @override
  String get ex_superman_desc => 'Acuestate boca abajo y levanta simultaneamente brazos y piernas del suelo. Manten brevemente.';

  @override
  String get ex_reverse_snow_angels => 'Angeles de Nieve Invertidos';

  @override
  String get ex_reverse_snow_angels_desc => 'Acuestate boca abajo con brazos sobre la cabeza. Barre los brazos por el suelo en arco hacia los lados.';

  @override
  String get ex_overhead_press => 'Press Militar';

  @override
  String get ex_overhead_press_desc => 'Empuja una barra sobre la cabeza desde la altura de los hombros. De pie con pies al ancho de hombros.';

  @override
  String get ex_dumbbell_shoulder_press => 'Press de Hombro con Mancuernas';

  @override
  String get ex_dumbbell_shoulder_press_desc => 'Empuja mancuernas sobre la cabeza desde la altura de los hombros. Sentado o de pie.';

  @override
  String get ex_arnold_press => 'Press Arnold';

  @override
  String get ex_arnold_press_desc => 'Comienza con las palmas hacia ti, rota mientras empujas hacia arriba. Trabaja las tres cabezas del deltoides.';

  @override
  String get ex_lateral_raises => 'Elevaciones Laterales';

  @override
  String get ex_lateral_raises_desc => 'Levanta mancuernas hacia los lados hasta que los brazos esten paralelos al suelo. Trabaja deltoides lateral.';

  @override
  String get ex_front_raises => 'Elevaciones Frontales';

  @override
  String get ex_front_raises_desc => 'Levanta mancuernas al frente hasta la altura de los hombros. Trabaja deltoides anterior.';

  @override
  String get ex_rear_delt_flyes => 'Aperturas de Deltoides Posterior';

  @override
  String get ex_rear_delt_flyes_desc => 'Inclinate hacia adelante y levanta mancuernas hacia los lados. Trabaja deltoides posterior.';

  @override
  String get ex_upright_row => 'Remo al Menton';

  @override
  String get ex_upright_row_desc => 'Tira de la barra recta hacia arriba a lo largo del cuerpo hasta la altura del menton. Trabaja trapecios y deltoides.';

  @override
  String get ex_shrugs => 'Encogimientos';

  @override
  String get ex_shrugs_desc => 'Sostene mancuernas a los lados y levanta los hombros hacia las orejas.';

  @override
  String get ex_pike_push_ups => 'Flexiones Pike';

  @override
  String get ex_pike_push_ups_desc => 'Flexiones con caderas elevadas, cuerpo en V invertida. Trabaja hombros como un press sobre la cabeza.';

  @override
  String get ex_military_press => 'Press Militar Estricto';

  @override
  String get ex_military_press_desc => 'Press de barra estricto sobre la cabeza sin impulso de piernas. De pie o sentado con rack.';

  @override
  String get ex_barbell_curl => 'Curl con Barra';

  @override
  String get ex_barbell_curl_desc => 'De pie, curla una barra con agarre supino. Manten los codos pegados al cuerpo.';

  @override
  String get ex_dumbbell_curl => 'Curl con Mancuernas';

  @override
  String get ex_dumbbell_curl_desc => 'Curla mancuernas alternando o simultaneamente. Controla el descenso.';

  @override
  String get ex_hammer_curl => 'Curl Martillo';

  @override
  String get ex_hammer_curl_desc => 'Curla mancuernas con agarre neutro (martillo). Trabaja braquial y antebrazos.';

  @override
  String get ex_concentration_curl => 'Curl de Concentracion';

  @override
  String get ex_concentration_curl_desc => 'Sentado, curla una mancuerna con el codo apoyado en la cara interna del muslo.';

  @override
  String get ex_preacher_curl => 'Curl en Banco Scott';

  @override
  String get ex_preacher_curl_desc => 'Curla en un banco Scott para aislar los biceps. Usa barra EZ para mayor comodidad.';

  @override
  String get ex_incline_dumbbell_curl => 'Curl Inclinado con Mancuernas';

  @override
  String get ex_incline_dumbbell_curl_desc => 'Curla mancuernas sentado en un banco inclinado. Proporciona mayor estiramiento.';

  @override
  String get ex_cable_curl => 'Curl en Cable';

  @override
  String get ex_cable_curl_desc => 'Curla usando una maquina de cable para tension constante durante todo el movimiento.';

  @override
  String get ex_ez_bar_curl => 'Curl con Barra EZ';

  @override
  String get ex_ez_bar_curl_desc => 'Curla con una barra EZ. El agarre angulado reduce la tension en las munecas.';

  @override
  String get ex_reverse_curl => 'Curl Inverso';

  @override
  String get ex_reverse_curl_desc => 'Curla con agarre prono (por encima). Trabaja braquiorradial y antebrazos.';

  @override
  String get ex_close_grip_bench => 'Press de Banca Agarre Cerrado';

  @override
  String get ex_close_grip_bench_desc => 'Press de banca con manos al ancho de hombros o mas juntas. Enfatiza triceps.';

  @override
  String get ex_tricep_dips => 'Fondos para Triceps';

  @override
  String get ex_tricep_dips_desc => 'Fondos con cuerpo recto en barras paralelas o silla. Manten los codos pegados al cuerpo.';

  @override
  String get ex_skull_crushers => 'Rompecraneos';

  @override
  String get ex_skull_crushers_desc => 'Acuestate en un banco y baja la barra o mancuernas hacia la frente, luego extiende los brazos.';

  @override
  String get ex_tricep_pushdown => 'Extension de Triceps en Polea';

  @override
  String get ex_tricep_pushdown_desc => 'Empuja la barra hacia abajo en una maquina de cable. Manten los codos fijos.';

  @override
  String get ex_overhead_tricep_extension => 'Extension de Triceps sobre Cabeza';

  @override
  String get ex_overhead_tricep_ext_desc => 'Sostene una mancuerna sobre la cabeza con ambas manos y baja detras de la cabeza.';

  @override
  String get ex_kickbacks => 'Patada de Triceps';

  @override
  String get ex_kickbacks_desc => 'Inclinate hacia adelante y extiende la mancuerna hacia atras. Aprieta el triceps en la extension completa.';

  @override
  String get ex_diamond_push_ups_tricep => 'Flexiones Diamante (Triceps)';

  @override
  String get ex_diamond_push_ups_tricep_desc => 'Flexiones con manos en posicion diamante, enfocando la activacion del triceps.';

  @override
  String get ex_rope_pushdown => 'Extension con Cuerda';

  @override
  String get ex_rope_pushdown_desc => 'Empuja la cuerda hacia abajo y separa los extremos al final para maxima contraccion.';

  @override
  String get ex_barbell_squat => 'Sentadilla con Barra';

  @override
  String get ex_barbell_squat_desc => 'Coloca la barra en la parte alta de tu espalda y baja hasta que los muslos esten paralelos o por debajo.';

  @override
  String get ex_goblet_squat => 'Sentadilla Goblet';

  @override
  String get ex_goblet_squat_desc => 'Sostene una mancuerna pegada al pecho y realiza una sentadilla. Excelente para aprender la tecnica.';

  @override
  String get ex_leg_press => 'Prensa de Piernas';

  @override
  String get ex_leg_press_desc => 'Sientate en la prensa de piernas y empuja la plataforma extendiendo tus piernas.';

  @override
  String get ex_lunges => 'Desplantes';

  @override
  String get ex_lunges_desc => 'Da un paso adelante y baja la rodilla trasera hacia el suelo. Alterna piernas.';

  @override
  String get ex_bulgarian_split_squat => 'Sentadilla Bulgara';

  @override
  String get ex_bulgarian_split_squat_desc => 'Coloca un pie detras de ti en un banco. Baja la cadera hasta que el muslo delantero este paralelo. Trabaja gluteos y cuadriceps.';

  @override
  String get ex_leg_curl => 'Curl de Pierna';

  @override
  String get ex_leg_curl_desc => 'Acuestate en la maquina de curl y lleva los talones hacia los gluteos.';

  @override
  String get ex_leg_extension => 'Extension de Pierna';

  @override
  String get ex_leg_extension_desc => 'Sientate en la maquina y extiende las piernas hacia adelante. Aisla cuadriceps.';

  @override
  String get ex_calf_raises => 'Elevaciones de Pantorrilla';

  @override
  String get ex_calf_raises_desc => 'De pie sobre las puntas de los pies, levanta los talones. Sostene mancuernas para peso adicional.';

  @override
  String get ex_romanian_deadlift => 'Peso Muerto Rumano';

  @override
  String get ex_romanian_deadlift_desc => 'Inclina las caderas con ligera flexion de rodillas, bajando el peso a lo largo de las piernas.';

  @override
  String get ex_wall_sit => 'Sentadilla en Pared';

  @override
  String get ex_wall_sit_desc => 'Apoyate contra una pared con las rodillas a 90 grados. Manten la posicion por tiempo.';

  @override
  String get ex_step_ups => 'Subidas al Banco';

  @override
  String get ex_step_ups_desc => 'Sube a un banco o plataforma impulsandote con el talon. Alterna piernas.';

  @override
  String get ex_sumo_squat => 'Sentadilla Sumo';

  @override
  String get ex_sumo_squat_desc => 'Sentadilla con postura amplia y puntas de los pies hacia afuera. Sostene una mancuerna con ambas manos.';

  @override
  String get ex_front_squat => 'Sentadilla Frontal';

  @override
  String get ex_front_squat_desc => 'Sostene la barra frente a los hombros y baja. Enfatiza cuadriceps.';

  @override
  String get ex_hack_squat => 'Sentadilla Hack';

  @override
  String get ex_hack_squat_desc => 'Sentadilla en la maquina hack. Movimiento guiado enfocado en cuadriceps.';

  @override
  String get ex_crunches => 'Abdominales';

  @override
  String get ex_crunches_desc => 'Acuestate boca arriba con rodillas flexionadas. Despega los hombros del suelo hacia las rodillas.';

  @override
  String get ex_plank => 'Plancha';

  @override
  String get ex_plank_desc => 'Manten la posicion de flexion sobre los antebrazos. Manten el cuerpo en linea recta.';

  @override
  String get ex_side_plank => 'Plancha Lateral';

  @override
  String get ex_side_plank_desc => 'Soporta tu cuerpo de lado sobre un antebrazo. Trabaja oblicuos y estabilidad del core.';

  @override
  String get ex_russian_twist => 'Giro Ruso';

  @override
  String get ex_russian_twist_desc => 'Sentado con rodillas flexionadas, inclinate ligeramente hacia atras y rota el torso de lado a lado.';

  @override
  String get ex_leg_raises => 'Elevacion de Piernas';

  @override
  String get ex_leg_raises_desc => 'Acuestate boca arriba y levanta las piernas a 90 grados sin flexionar las rodillas.';

  @override
  String get ex_hanging_leg_raises => 'Elevacion de Piernas Colgado';

  @override
  String get ex_hanging_leg_raises_desc => 'Cuelgate de una barra y levanta las piernas a 90 grados. Ejercicio avanzado de core.';

  @override
  String get ex_bicycle_crunches => 'Abdominales Bicicleta';

  @override
  String get ex_bicycle_crunches_desc => 'Alterna llevando cada codo a la rodilla opuesta en un movimiento de pedaleo.';

  @override
  String get ex_mountain_climbers => 'Escaladores';

  @override
  String get ex_mountain_climbers_desc => 'En posicion de flexion, alterna llevando las rodillas hacia el pecho rapidamente.';

  @override
  String get ex_ab_wheel_rollout => 'Rueda Abdominal';

  @override
  String get ex_ab_wheel_rollout_desc => 'De rodillas, rueda la rueda abdominal hacia adelante extendiendo el cuerpo, luego regresa.';

  @override
  String get ex_cable_crunch => 'Crunch en Cable';

  @override
  String get ex_cable_crunch_desc => 'De rodillas frente a una maquina de cable, realiza un crunch contra la resistencia.';

  @override
  String get ex_dead_bug => 'Dead Bug';

  @override
  String get ex_dead_bug_desc => 'Acuestate boca arriba y alterna extendiendo brazo y pierna opuestos manteniendo la espalda plana.';

  @override
  String get ex_flutter_kicks => 'Patadas de Aleteo';

  @override
  String get ex_flutter_kicks_desc => 'Acuestate boca arriba y alterna patadas rapidas arriba y abajo con las piernas.';

  @override
  String get ex_hip_thrust => 'Empuje de Cadera';

  @override
  String get ex_hip_thrust_desc => 'Sientate con la parte alta de la espalda en un banco, coloca peso en las caderas y empuja hacia arriba.';

  @override
  String get ex_glute_bridge => 'Puente de Gluteos';

  @override
  String get ex_glute_bridge_desc => 'Acuestate boca arriba, pies planos, y levanta las caderas apretando los gluteos.';

  @override
  String get ex_single_leg_glute_bridge => 'Puente de Gluteo a Una Pierna';

  @override
  String get ex_single_leg_glute_bridge_desc => 'Realiza un puente de gluteos con una pierna extendida. Trabaja cada gluteo individualmente.';

  @override
  String get ex_donkey_kicks => 'Patada de Burro';

  @override
  String get ex_donkey_kicks_desc => 'En cuatro puntos, impulsa un talon hacia el techo. Manten la rodilla a 90 grados.';

  @override
  String get ex_fire_hydrants => 'Hidrante';

  @override
  String get ex_fire_hydrants_desc => 'En cuatro puntos, levanta una rodilla hacia el lado. Trabaja abductores de cadera y gluteos.';

  @override
  String get ex_cable_kickback => 'Patada en Cable';

  @override
  String get ex_cable_kickback_desc => 'Conecta una tobillera a un cable bajo y patea la pierna hacia atras. Aisla gluteos.';

  @override
  String get ex_sumo_deadlift => 'Peso Muerto Sumo';

  @override
  String get ex_sumo_deadlift_desc => 'Peso muerto con postura amplia. Mayor enfasis en gluteos y cara interna del muslo.';

  @override
  String get ex_curtsy_lunge => 'Desplante Cruzado';

  @override
  String get ex_curtsy_lunge_desc => 'Cruza una pierna diagonalmente detras de la otra y baja. Trabaja gluteos y cara externa del muslo.';

  @override
  String get selectDayToTrain => 'Selecciona un dia para entrenar';

  @override
  String exercisesCount(int count) {
    return '$count ejercicios';
  }

  @override
  String get readyToTrain => 'Listo para entrenar?';

  @override
  String get tapToStart => 'Toca un dia para iniciar tu sesion de entrenamiento';

  @override
  String get watchTutorial => 'Ver tutorial';

  @override
  String get weightLog => 'Registro de Peso';

  @override
  String get addWeight => 'Registrar Peso';

  @override
  String get currentWeight => 'Peso Actual';

  @override
  String get weightProgress => 'Progreso de Peso';

  @override
  String get weightHistory => 'Historial';

  @override
  String get noWeightLogs => 'Aun no hay registros de peso. Toca + para registrar tu peso actual.';

  @override
  String get markRestDay => 'Marcar dia de descanso';

  @override
  String get removeRestDay => 'Quitar dia de descanso';

  @override
  String get restDayMarked => 'Dia de descanso';

  @override
  String get exercisesPerDayTitle => 'Ejercicios por dia';

  @override
  String get exercisesPerDayAuto => 'Auto';

  @override
  String get exercisesPerDayAutoDesc => 'El numero de ejercicios se ajusta automaticamente segun tu nivel y objetivo';

  @override
  String get changePhoto => 'Cambiar foto';

  @override
  String get takePhoto => 'Tomar foto';

  @override
  String get chooseFromGallery => 'Elegir de galeria';

  @override
  String get weightReminderTitle => 'Registra tu peso';

  @override
  String get weightReminderBody => 'Han pasado 15 dias desde tu ultimo registro de peso. Actualiza tu progreso!';

  @override
  String get addExercise => 'Agregar ejercicio';

  @override
  String get dayCompleted => 'Completado';

  @override
  String get weekComplete => 'Semana Completa!';

  @override
  String weekProgressCount(int completed, int total) {
    return '$completed de $total dias';
  }

  @override
  String get estimatedCalories => 'Cal. Estimadas';

  @override
  String get kcalUnit => 'kcal';

  @override
  String get swapExercise => 'Cambiar ejercicio';

  @override
  String get removeExercise => 'Quitar ejercicio';

  @override
  String levelLabel(int level) {
    return 'Nivel $level';
  }

  @override
  String get xpProgress => 'Progreso XP';

  @override
  String xpToNextLevel(int xp) {
    return '$xp XP para el siguiente nivel';
  }

  @override
  String get rankRookie => 'Novato';

  @override
  String get rankFighter => 'Luchador';

  @override
  String get rankWarrior => 'Guerrero';

  @override
  String get rankChampion => 'Campeon';

  @override
  String get rankLegend => 'Leyenda';

  @override
  String get rankMaster => 'Maestro';

  @override
  String get achievementsTitle => 'Logros';

  @override
  String get workoutsCompletedLabel => 'Entrenamientos';

  @override
  String get plansCompletedLabel => 'Planes completos';

  @override
  String get bestStreakLabel => 'Mejor racha';

  @override
  String get avgVolumePerSession => 'Vol. Promedio';

  @override
  String get performanceOverview => 'Rendimiento General';

  @override
  String get radarConsistency => 'Constancia';

  @override
  String get radarStreak => 'Racha';

  @override
  String get radarVolume => 'Volumen';

  @override
  String get radarEndurance => 'Resistencia';

  @override
  String get radarDedication => 'Dedicacion';

  @override
  String xpEarnedMessage(int xp) {
    return '+$xp XP ganados';
  }

  @override
  String levelUpMessage(int level) {
    return 'Subiste al nivel $level!';
  }

  @override
  String get difficultyBeginner => 'Principiante';

  @override
  String get difficultyIntermediate => 'Intermedio';

  @override
  String get difficultyAdvanced => 'Avanzado';

  @override
  String get difficultyLabel => 'Dificultad';

  @override
  String get workoutCompleteTitle => 'Entrenamiento completado!';

  @override
  String get workoutSummaryTitle => 'Resumen del entrenamiento';

  @override
  String get durationLabel => 'Duracion';

  @override
  String get setsCompletedLabel => 'Series completadas';

  @override
  String get caloriesBurnedLabel => 'Calorias quemadas';

  @override
  String get xpGainedLabel => 'XP ganados';

  @override
  String levelUpCongrats(int level) {
    return 'Felicidades! Subiste al nivel $level!';
  }

  @override
  String get continueButton => 'Continuar';

  @override
  String minutesShort(int min) {
    return '$min min';
  }

  @override
  String kcalValue(int kcal) {
    return '$kcal kcal';
  }
}
