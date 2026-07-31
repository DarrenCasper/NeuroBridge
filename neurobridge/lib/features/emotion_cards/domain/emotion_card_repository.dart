import 'package:neurobridge/features/emotion_cards/domain/emotion_card.dart';

abstract interface class EmotionCardRepository {
  Future<List<EmotionCard>> getCards();

  Future<void> addCard(EmotionCard card);
}
