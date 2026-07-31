import 'package:flutter/material.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';
import 'package:neurobridge/core/widgets/nb_button.dart';
import 'package:neurobridge/core/widgets/nb_card.dart';
import 'package:neurobridge/core/widgets/nb_chip.dart';
import 'package:neurobridge/core/widgets/nb_emotion_tile.dart';
import 'package:neurobridge/core/widgets/nb_empty_state.dart';
import 'package:neurobridge/core/widgets/nb_section_header.dart';

/// Scratch gallery for reviewing the design system before any real screen
/// exists. Not part of the shipped navigation graph — remove or gate behind
/// a debug flag once the feature screens land.
class TokensGalleryScreen extends StatefulWidget {
  const TokensGalleryScreen({super.key});

  @override
  State<TokensGalleryScreen> createState() => _TokensGalleryScreenState();
}

class _TokensGalleryScreenState extends State<TokensGalleryScreen> {
  int _selectedChip = 0;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final type = context.type;

    return Scaffold(
      appBar: AppBar(title: const Text('Dev · Tokens')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenEdge),
        children: [
          _Section(
            title: 'Warna — chrome',
            child: Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              children: [
                _Swatch('canvas', colors.canvas),
                _Swatch('paper', colors.paper),
                _Swatch('irisWash', colors.irisWash),
                _Swatch('iris', colors.iris, light: true),
                _Swatch('irisDeep', colors.irisDeep, light: true),
                _Swatch('ink', colors.ink, light: true),
                _Swatch('slate', colors.slate, light: true),
                _Swatch('hairline', colors.hairline),
              ],
            ),
          ),
          _sectionGap,
          _Section(
            title: 'Warna — emosi',
            child: Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              children: [
                for (final kind in EmotionKind.values)
                  _Swatch(
                    '${kind.emoji} ${kind.label}',
                    kind.accent,
                    light: true,
                    wash: kind.wash,
                  ),
              ],
            ),
          ),
          _sectionGap,
          _Section(
            title: 'Tipografi',
            child: NbCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Display 28/700', style: type.display),
                  const SizedBox(height: AppSpacing.md),
                  Text('Title 20/600', style: type.title),
                  const SizedBox(height: AppSpacing.md),
                  Text('Subtitle 16/600', style: type.subtitle),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Body 15/400 — jarak baris 1.5 untuk teks panjang yang '
                    'dibaca orang tua saat lelah.',
                    style: type.body,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('LABEL 14/500', style: type.label),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    '14:32 · Caption 13/400 tabular',
                    style: type.caption.tabular,
                  ),
                ],
              ),
            ),
          ),
          _sectionGap,
          _Section(
            title: 'Spasi (4pt scale)',
            child: NbCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final step in [
                    ('xs', AppSpacing.xs),
                    ('sm', AppSpacing.sm),
                    ('md', AppSpacing.md),
                    ('lg', AppSpacing.lg),
                    ('xl', AppSpacing.xl),
                    ('xxl', AppSpacing.xxl),
                    ('xxxl', AppSpacing.xxxl),
                    ('huge', AppSpacing.huge),
                  ])
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 56,
                            child: Text(
                              '${step.$1} ${step.$2.toInt()}',
                              style: type.caption,
                            ),
                          ),
                          Container(
                            width: step.$2,
                            height: 16,
                            color: colors.iris,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          _sectionGap,
          _Section(
            title: 'NbSectionHeader',
            child: NbCard(
              child: Column(
                children: [
                  const NbSectionHeader(title: 'Tanpa aksi'),
                  const SizedBox(height: AppSpacing.md),
                  NbSectionHeader(
                    title: 'Riwayat terkini',
                    actionLabel: 'Lihat semua',
                    onAction: () {},
                  ),
                ],
              ),
            ),
          ),
          _sectionGap,
          _Section(
            title: 'NbButton',
            child: NbCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: AppSpacing.md,
                    runSpacing: AppSpacing.md,
                    children: [
                      NbButton(label: 'Primary', onPressed: () {}),
                      const NbButton(label: 'Primary disabled'),
                      NbButton(
                        label: 'Secondary',
                        variant: NbButtonVariant.secondary,
                        onPressed: () {},
                      ),
                      NbButton(
                        label: 'Dengan ikon',
                        icon: Icons.favorite_outline,
                        onPressed: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  NbButton(
                    label: 'Lebar penuh',
                    expand: true,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
          _sectionGap,
          _Section(
            title: 'NbChip',
            child: NbCard(
              child: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (var i = 0; i < 4; i++)
                    NbChip(
                      label: 'Filter ${i + 1}',
                      selected: _selectedChip == i,
                      onTap: () => setState(() => _selectedChip = i),
                    ),
                ],
              ),
            ),
          ),
          _sectionGap,
          _Section(
            title: 'NbEmotionTile',
            child: GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: AppSpacing.md,
              crossAxisSpacing: AppSpacing.md,
              childAspectRatio: 0.95,
              children: [
                for (final kind in EmotionKind.values)
                  NbEmotionTile.fromKind(kind, onTap: () {}),
              ],
            ),
          ),
          _sectionGap,
          _Section(
            title: 'NbEmptyState — dengan aksi',
            child: NbCard(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl),
              child: NbEmptyState(
                emoji: '📔',
                message: 'Belum ada catatan hari ini.',
                actionLabel: 'Tulis entri pertama',
                onAction: () {},
              ),
            ),
          ),
          _sectionGap,
          const _Section(
            title: 'NbEmptyState — tanpa aksi',
            child: NbCard(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.xxl),
              child: NbEmptyState(
                emoji: '🔍',
                message: "Tidak ada yang cocok dengan 'terapi malam'.",
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.huge),
        ],
      ),
    );
  }
}

const _sectionGap = SizedBox(height: AppSpacing.sectionGap);

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.type.title),
        const SizedBox(height: AppSpacing.md),
        child,
      ],
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch(this.name, this.color, {this.light = false, this.wash});

  final String name;
  final Color color;
  final bool light;
  final Color? wash;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: 108,
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: wash ?? colors.paper,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: colors.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(AppRadius.card - 4),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            name,
            style: context.type.caption,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
