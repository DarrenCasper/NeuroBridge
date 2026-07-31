import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:neurobridge/data/fixtures/seed_data.dart';
import 'package:neurobridge/features/emotion_cards/data/in_memory_emotion_card_repository.dart';
import 'package:neurobridge/features/emotion_cards/domain/emotion_card.dart';
import 'package:neurobridge/features/emotion_cards/domain/emotion_card_repository.dart';

/// Swapping in a real backend later means editing only this provider —
/// nothing that reads [emotionCardRepositoryProvider] needs to change.
final Provider<EmotionCardRepository> emotionCardRepositoryProvider =
    Provider<EmotionCardRepository>((ref) {
      return InMemoryEmotionCardRepository(cards: seedEmotionCards);
    });

final FutureProvider<List<EmotionCard>> emotionCardsProvider =
    FutureProvider<List<EmotionCard>>((ref) {
      return ref.watch(emotionCardRepositoryProvider).getCards();
    });
