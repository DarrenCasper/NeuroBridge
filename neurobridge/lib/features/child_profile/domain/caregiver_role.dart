/// Who logged a journal entry or holds a role on a child's care team.
/// This is the whole collaborative point of the product — always shown.
enum CaregiverRole {
  orangTua(label: 'Orang tua', emoji: '👪'),
  guru(label: 'Guru', emoji: '👩‍🏫'),
  terapis(label: 'Terapis', emoji: '🧑‍⚕️')
  ;

  const CaregiverRole({required this.label, required this.emoji});

  final String label;
  final String emoji;
}
