/// The three-face rating shown after a Mode Tenang activity, and reused on
/// the journal entry form for "yang sudah dicoba" effectiveness.
enum EffectivenessRating {
  membantu(label: 'Membantu', emoji: '😊'),
  sedikitMembantu(label: 'Sedikit membantu', emoji: '😐'),
  belumMembantu(label: 'Belum membantu', emoji: '😕')
  ;

  const EffectivenessRating({required this.label, required this.emoji});

  final String label;
  final String emoji;
}
