/// Who logged a journal entry or holds a role on a child's care team.
/// This is the whole collaborative point of the product — always shown.
enum CaregiverRole {
  orangTua(label: 'Orang tua'),
  guru(label: 'Guru'),
  terapis(label: 'Terapis')
  ;

  const CaregiverRole({required this.label});

  final String label;
}
