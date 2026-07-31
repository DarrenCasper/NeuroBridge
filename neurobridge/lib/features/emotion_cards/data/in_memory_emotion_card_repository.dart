import 'package:neurobridge/features/emotion_cards/domain/emotion_card.dart';
import 'package:neurobridge/features/emotion_cards/domain/emotion_card_repository.dart';

class InMemoryEmotionCardRepository implements EmotionCardRepository {
  InMemoryEmotionCardRepository({required List<EmotionCard> cards})
    : _cards = List.of(cards);

  final List<EmotionCard> _cards;

  @override
  Future<List<EmotionCard>> getCards() async => List.unmodifiable(_cards);

  @override
  Future<void> addCard(EmotionCard card) async {
    _cards.add(card);
  }
}
