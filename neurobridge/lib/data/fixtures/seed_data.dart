import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/features/calm_mode/domain/calm_activity.dart';
import 'package:neurobridge/features/calm_mode/domain/calm_session_record.dart';
import 'package:neurobridge/features/calm_mode/domain/effectiveness_rating.dart';
import 'package:neurobridge/features/child_profile/domain/caregiver.dart';
import 'package:neurobridge/features/child_profile/domain/caregiver_role.dart';
import 'package:neurobridge/features/child_profile/domain/child_profile.dart';
import 'package:neurobridge/features/emotion_cards/domain/emotion_card.dart';
import 'package:neurobridge/features/journal/domain/journal_entry.dart';

/// ~30 days of seeded, deterministic fixture history for two children.
/// Arka is dense on purpose — his data is what the Beranda "Neuro berkata"
/// insight card and the Perkembangan charts are built against, so the
/// clustering below (Marah in the late afternoon, Tenang after therapy,
/// a bad week of Sedih) has to hold up, not just look plausible.
/// Kirana is sparse on purpose — she's what a brand-new user's app looks
/// like, and the state that exposes bad empty states.
const String arkaId = 'child-arka';
const String kiranaId = 'child-kirana';

const String _caregiverBuRina = 'cg-bu-rina';
const String _caregiverPakBudi = 'cg-pak-budi';
const String _caregiverBuSari = 'cg-bu-sari';
const String _caregiverKakDewi = 'cg-kak-dewi';
const String _caregiverBuNadia = 'cg-bu-nadia';

final List<ChildProfile> seedChildren = [
  const ChildProfile(
    id: arkaId,
    name: 'Arka',
    age: 6,
    avatarEmoji: '👦',
    diagnosisNote: 'Autisme nonverbal, sensitif terhadap suara keras',
    therapySchedule: 'Selasa & Jumat, 10.00',
  ),
  const ChildProfile(
    id: kiranaId,
    name: 'Kirana',
    age: 4,
    avatarEmoji: '👧',
    diagnosisNote: 'Baru terdiagnosis, masih tahap observasi awal',
    therapySchedule: 'Kamis, 09.00',
  ),
];

final List<Caregiver> seedCaregivers = [
  const Caregiver(
    id: _caregiverBuRina,
    childId: arkaId,
    name: 'Bu Rina',
    role: CaregiverRole.orangTua,
    avatarEmoji: '👩',
  ),
  const Caregiver(
    id: _caregiverPakBudi,
    childId: arkaId,
    name: 'Pak Budi',
    role: CaregiverRole.orangTua,
    avatarEmoji: '👨',
  ),
  const Caregiver(
    id: _caregiverBuSari,
    childId: arkaId,
    name: 'Bu Sari',
    role: CaregiverRole.guru,
    avatarEmoji: '👩‍🏫',
  ),
  const Caregiver(
    id: _caregiverKakDewi,
    childId: arkaId,
    name: 'Kak Dewi',
    role: CaregiverRole.terapis,
    avatarEmoji: '🧑‍⚕️',
  ),
  const Caregiver(
    id: _caregiverBuNadia,
    childId: kiranaId,
    name: 'Bu Nadia',
    role: CaregiverRole.orangTua,
    avatarEmoji: '👩',
  ),
  const Caregiver(
    id: _caregiverKakDewi,
    childId: kiranaId,
    name: 'Kak Dewi',
    role: CaregiverRole.terapis,
    avatarEmoji: '🧑‍⚕️',
  ),
];

final List<EmotionCard> seedEmotionCards = [
  for (final kind in EmotionKind.values)
    EmotionCard(
      id: 'card-${kind.name}',
      kind: kind,
      emoji: kind.emoji,
      label: kind.label,
    ),
];

final List<CalmActivity> seedCalmActivities = [
  const CalmActivity(
    id: 'activity-breathing',
    name: 'Pernapasan 4-7-8',
    durationMinutes: 3,
    description: 'Latihan napas berirama untuk menenangkan tubuh.',
    icon: Icons.air_rounded,
  ),
  const CalmActivity(
    id: 'activity-deep-pressure',
    name: 'Tekanan dalam',
    durationMinutes: 5,
    description: 'Pelukan erat atau selimut berat untuk sistem saraf.',
    icon: Icons.favorite_rounded,
  ),
  const CalmActivity(
    id: 'activity-soft-music',
    name: 'Musik lembut',
    durationMinutes: 5,
    description: 'Musik instrumental lembut untuk meredakan ketegangan.',
    icon: Icons.music_note_rounded,
  ),
  const CalmActivity(
    id: 'activity-visual-countdown',
    name: 'Hitung mundur visual',
    durationMinutes: 2,
    description: 'Hitung mundur dengan animasi yang menenangkan.',
    icon: Icons.timer_outlined,
  ),
  const CalmActivity(
    id: 'activity-dark-room',
    name: 'Ruang gelap',
    durationMinutes: 10,
    description: 'Waktu tenang di ruangan dengan cahaya redup.',
    icon: Icons.nights_stay_rounded,
  ),
];

DateTime _todayAt(int hour, [int minute = 0]) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day, hour, minute);
}

DateTime _daysAgoAt(int daysAgo, int hour, [int minute = 0]) {
  return _todayAt(hour, minute).subtract(Duration(days: daysAgo));
}

const List<String> _routineTags = ['Di rumah', 'Makan'];
const List<String> _schoolTags = ['Di sekolah', 'Bermain'];
const List<String> _homeAfternoonTags = ['Di rumah'];
const List<String> _therapyTags = ['Terapi'];
const List<String> _eveningTags = ['Di rumah', 'Tidur'];

const Map<EmotionKind, String> _routineDescriptions = {
  EmotionKind.senang: 'Ceria dan aktif sepanjang pagi.',
  EmotionKind.lelah: 'Terlihat lelah, gerakannya melambat.',
  EmotionKind.tenang: 'Tenang dan mudah diajak berkomunikasi.',
};

/// Arka's 30-day history is built so the last-7-day Marah signal the Neuro
/// insight card reads is *mathematically* dominant, not just probably so —
/// every other slot below is bounded by an invariant that holds for any
/// 7-day window regardless of which real weekday "today" happens to be:
///
/// - Afternoon Marah fires unconditionally every day → exactly 7.
/// - Routine rotates a fixed 3-kind cycle over the 7 local day-indices,
///   which always splits 3/2/2 → at most 3 per kind.
/// - School fires only on weekdays → any 7 consecutive calendar days
///   contain exactly 5 weekdays, always.
/// - Therapy fires only Tue/Fri → any 7 consecutive calendar days contain
///   exactly one Tuesday and one Friday, always.
///
/// So the worst case for any non-Marah kind in the last 7 days is 5
/// (school's Cemas), two clear of Marah's 7 — safe for any date the app
/// is opened on, not just today.
List<JournalEntry> _buildArkaEntries() {
  final entries = <JournalEntry>[];
  var counter = 0;
  String nextId() => 'arka-je-${counter++}';

  const routineKinds = [
    EmotionKind.senang,
    EmotionKind.lelah,
    EmotionKind.tenang,
  ];

  for (var daysAgo = 29; daysAgo >= 0; daysAgo--) {
    final day = _daysAgoAt(daysAgo, 0);
    final weekday = day.weekday;
    final isWeekend =
        weekday == DateTime.saturday || weekday == DateTime.sunday;
    final isTherapyDay =
        weekday == DateTime.tuesday || weekday == DateTime.friday;
    final isBadWeek = daysAgo >= 14 && daysAgo <= 20;
    final isRecentWindow = daysAgo <= 6;

    // Routine: fires every day, rotating through a fixed 3-kind cycle.
    final routineKind = routineKinds[daysAgo % routineKinds.length];
    entries.add(
      JournalEntry(
        id: nextId(),
        childId: arkaId,
        kind: routineKind,
        timestamp: _daysAgoAt(daysAgo, 8, 15 + (daysAgo % 4) * 8),
        contextTags: _routineTags,
        description: _routineDescriptions[routineKind]!,
        trigger: 'Rutinitas pagi',
        whatTried: 'Rutinitas pagi seperti biasa',
        authorId: _caregiverBuRina,
        authorName: 'Bu Rina',
        authorRole: CaregiverRole.orangTua,
      ),
    );

    // School hours entry on weekdays, logged by the teacher.
    if (!isWeekend) {
      entries.add(
        JournalEntry(
          id: nextId(),
          childId: arkaId,
          kind: EmotionKind.cemas,
          timestamp: _daysAgoAt(daysAgo, 12, 30 + (daysAgo % 2) * 15),
          contextTags: _schoolTags,
          description: 'Cemas saat suasana kelas ramai, butuh jeda sendiri.',
          trigger: 'Suasana kelas ramai',
          whatTried: 'Diberi sudut tenang di kelas',
          authorId: _caregiverBuSari,
          authorName: 'Bu Sari',
          authorRole: CaregiverRole.guru,
        ),
      );
    }

    // Right after therapy on Tue/Fri — clearly Tenang, logged by the
    // therapist. This is the "more Tenang after therapy" pattern.
    if (isTherapyDay) {
      entries.add(
        JournalEntry(
          id: nextId(),
          childId: arkaId,
          kind: EmotionKind.tenang,
          timestamp: _daysAgoAt(daysAgo, 11, 10),
          contextTags: _therapyTags,
          description: 'Tenang dan kooperatif sepanjang sesi terapi wicara.',
          trigger: 'Setelah sesi terapi',
          whatTried: 'Sesi terapi wicara terjadwal',
          authorId: _caregiverKakDewi,
          authorName: 'Kak Dewi',
          authorRole: CaregiverRole.terapis,
        ),
      );
    }

    // Late afternoon — fires every day. This is the dominant signal the
    // Neuro insight card reads; the one bad week swaps it for Sedih.
    final afternoonKind = isBadWeek ? EmotionKind.sedih : EmotionKind.marah;
    entries.add(
      JournalEntry(
        id: nextId(),
        childId: arkaId,
        kind: afternoonKind,
        timestamp: _daysAgoAt(daysAgo, 16, daysAgo % 15),
        contextTags: _homeAfternoonTags,
        description: isBadWeek
            ? 'Sedih dan menarik diri, sulit dialihkan.'
            : 'Rewel dan menjerit saat transisi pulang sekolah.',
        trigger: isBadWeek
            ? 'Perubahan rutinitas minggu ini'
            : 'Transisi pulang sekolah',
        whatTried: isBadWeek
            ? 'Dipeluk dan ditemani diam-diam'
            : 'Diajak ke ruang gelap sebentar',
        authorId: _caregiverBuRina,
        authorName: 'Bu Rina',
        authorRole: CaregiverRole.orangTua,
        effectiveness: EffectivenessRating.sedikitMembantu,
      ),
    );

    // Evening wind-down — extra density outside the safety-critical
    // recent window, so it can never dilute the Marah signal above.
    if (!isRecentWindow) {
      const eveningKinds = [
        EmotionKind.tenang,
        EmotionKind.lelah,
        EmotionKind.senang,
      ];
      final eveningIsRina = daysAgo.isEven;
      entries.add(
        JournalEntry(
          id: nextId(),
          childId: arkaId,
          kind: eveningKinds[daysAgo % eveningKinds.length],
          timestamp: _daysAgoAt(daysAgo, 19, 20 + (daysAgo % 3) * 10),
          contextTags: _eveningTags,
          description: 'Rutinitas malam berjalan lancar sebelum tidur.',
          trigger: 'Menjelang tidur',
          whatTried: 'Musik lembut sebelum tidur',
          authorId: eveningIsRina ? _caregiverBuRina : _caregiverPakBudi,
          authorName: eveningIsRina ? 'Bu Rina' : 'Pak Budi',
          authorRole: CaregiverRole.orangTua,
        ),
      );
    }
  }

  return entries;
}

List<JournalEntry> _buildKiranaEntries() {
  return [
    JournalEntry(
      id: 'kirana-je-0',
      childId: kiranaId,
      kind: EmotionKind.senang,
      timestamp: _daysAgoAt(2, 10),
      contextTags: const ['Di rumah', 'Bermain'],
      description: 'Senang bermain balok bersama ibu.',
      trigger: 'Waktu bermain',
      whatTried: 'Bermain balok susun',
      authorId: _caregiverBuNadia,
      authorName: 'Bu Nadia',
      authorRole: CaregiverRole.orangTua,
    ),
    JournalEntry(
      id: 'kirana-je-1',
      childId: kiranaId,
      kind: EmotionKind.cemas,
      timestamp: _daysAgoAt(6, 9, 15),
      contextTags: const ['Terapi'],
      description: 'Cemas di awal sesi observasi pertama.',
      trigger: 'Lingkungan baru',
      whatTried: 'Didampingi ibu di ruang terapi',
      authorId: _caregiverKakDewi,
      authorName: 'Kak Dewi',
      authorRole: CaregiverRole.terapis,
    ),
    JournalEntry(
      id: 'kirana-je-2',
      childId: kiranaId,
      kind: EmotionKind.lelah,
      timestamp: _daysAgoAt(11, 18, 45),
      contextTags: const ['Di rumah', 'Tidur'],
      description: 'Lelah setelah seharian bepergian.',
      trigger: 'Perjalanan jauh',
      whatTried: 'Tidur lebih awal',
      authorId: _caregiverBuNadia,
      authorName: 'Bu Nadia',
      authorRole: CaregiverRole.orangTua,
    ),
    JournalEntry(
      id: 'kirana-je-3',
      childId: kiranaId,
      kind: EmotionKind.sedih,
      timestamp: _daysAgoAt(19, 16, 30),
      contextTags: const ['Di rumah'],
      description: 'Sedih karena mainan favorit hilang.',
      trigger: 'Kehilangan mainan',
      whatTried: 'Dialihkan dengan buku cerita',
      authorId: _caregiverBuNadia,
      authorName: 'Bu Nadia',
      authorRole: CaregiverRole.orangTua,
    ),
  ];
}

final List<JournalEntry> seedJournalEntries = [
  ..._buildArkaEntries(),
  ..._buildKiranaEntries(),
];

List<CalmSessionRecord> _buildArkaCalmSessionRecords() {
  final records = <CalmSessionRecord>[];
  var counter = 0;

  // Deep pressure is the clear winner — "aktivitas paling efektif" should
  // point at it without ambiguity.
  for (var i = 0; i < 8; i++) {
    records.add(
      CalmSessionRecord(
        id: 'arka-calm-${counter++}',
        childId: arkaId,
        activityId: 'activity-deep-pressure',
        rating: i < 7
            ? EffectivenessRating.membantu
            : EffectivenessRating.sedikitMembantu,
        timestamp: _daysAgoAt(i * 3, 16, 30),
      ),
    );
  }
  for (var i = 0; i < 5; i++) {
    records.add(
      CalmSessionRecord(
        id: 'arka-calm-${counter++}',
        childId: arkaId,
        activityId: 'activity-breathing',
        rating: i < 2
            ? EffectivenessRating.membantu
            : EffectivenessRating.sedikitMembantu,
        timestamp: _daysAgoAt(i * 4 + 1, 17),
      ),
    );
  }
  for (var i = 0; i < 3; i++) {
    records.add(
      CalmSessionRecord(
        id: 'arka-calm-${counter++}',
        childId: arkaId,
        activityId: 'activity-dark-room',
        rating: EffectivenessRating.sedikitMembantu,
        timestamp: _daysAgoAt(i * 6 + 2, 16, 45),
      ),
    );
  }
  records.add(
    CalmSessionRecord(
      id: 'arka-calm-${counter++}',
      childId: arkaId,
      activityId: 'activity-visual-countdown',
      rating: EffectivenessRating.belumMembantu,
      timestamp: _daysAgoAt(9, 15, 50),
    ),
  );

  return records;
}

final List<CalmSessionRecord> seedCalmSessionRecords =
    _buildArkaCalmSessionRecords();
