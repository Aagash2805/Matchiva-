import 'package:material_ui/material_ui.dart';

import '../core/country_culture_data.dart';
import '../models/country_culture_profile.dart';

class _CultureAspectData {
  const _CultureAspectData({
    required this.food,
    required this.clothing,
    required this.festival,
    required this.tradition,
  });

  final String food;
  final String clothing;
  final String festival;
  final String tradition;
}

class CountryDetailScreen extends StatelessWidget {
  const CountryDetailScreen({super.key, required this.profile});

  final CountryCultureProfile profile;

  static const Map<String, _CultureAspectData> _aspects = {
    'India': _CultureAspectData(
      food: 'Regional dishes featuring rice, lentils, spices, and seasonal curries like dosa, biryani, and thali.',
      clothing: 'Saree, kurta-pajama, lehenga, and dhoti woven in cotton and silk.',
      festival: 'Diwali, Holi, Pongal, and Onam celebrating harvest, light, and community.',
      tradition: 'Hospitality ("Atithi Devo Bhava"), classical music, yoga, and rainwater stepwells.',
    ),
    'Japan': _CultureAspectData(
      food: 'Sushi, ramen, miso soup, and seasonal washoku meals emphasizing fresh ingredients.',
      clothing: 'Kimono and yukata worn during ceremonies and summer festivals.',
      festival: 'Hanami (cherry blossom viewing), Obon, and Tanabata.',
      tradition: 'Tea ceremony, origami, rain-chain gardens, and bowing etiquette.',
    ),
    'China': _CultureAspectData(
      food: 'Dumplings, noodles, dim sum, and regional wok dishes shared family-style.',
      clothing: 'Hanfu and qipao (cheongsam) showcasing silk embroidery.',
      festival: 'Lunar New Year, Mid-Autumn Festival, and Dragon Boat Festival.',
      tradition: 'Calligraphy, paper-cutting, tai chi, and courtyard cistern stewardship.',
    ),
    'Greece': _CultureAspectData(
      food: 'Mediterranean olives, feta cheese, moussaka, fresh seafood, and olive oil dishes.',
      clothing: 'Traditional embroidered fustanella and island woven linen garments.',
      festival: 'Easter celebrations, Apokries Carnival, and summer village panigyria.',
      tradition: 'Philoxenia (hospitality), folk circle dancing, and whitewashed cistern homes.',
    ),
    'Italy': _CultureAspectData(
      food: 'Handmade pasta, wood-fired pizza, risotto, gelato, and espresso.',
      clothing: 'Tailored regional styles alongside historic Renaissance festival attire.',
      festival: 'Carnevale di Venezia, Palio di Siena, and local harvest sagre.',
      tradition: 'Passeggiata evening strolls, family Sunday meals, and Venetian well squares.',
    ),
    'Mexico': _CultureAspectData(
      food: 'Tacos, mole, tamales, pozole, and heirloom corn-based cuisine.',
      clothing: 'Embroidered huipil blouses, rebozo shawls, and charro suits.',
      festival: 'Día de los Muertos, Cinco de Mayo, and Guelaguetza.',
      tradition: 'Mariachi music, colorful papier-mâché art, and community rooftop harvesting.',
    ),
    'International': _CultureAspectData(
      food: 'Fusion street foods, communal breads, rice bowls, and seasonal plant-based dishes shared across borders.',
      clothing: 'Blend of modern sustainable textiles with heritage patterns inspired by global craftsmanship.',
      festival: 'World Water Day (March 22), Earth Day (April 22), and international harvest celebrations.',
      tradition: 'Universal hospitality, ecological stewardship, and cross-cultural rainwater conservation.',
    ),
  };

  _CultureAspectData _getAspects() {
    return _aspects[profile.country] ??
        _CultureAspectData(
          food: 'Traditional ${profile.country} cuisine shaped by local harvests and regional spices.',
          clothing: 'Heritage garments reflecting ${profile.region} climate and artisanal weaving.',
          festival: 'Seasonal harvest and community festivals celebrating local heritage.',
          tradition: '${profile.tradition} — ${profile.keyPractice}.',
        );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final data = _getAspects();

    return Scaffold(
      appBar: AppBar(
        title: Text(profile.country),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [colors.primary, colors.tertiary],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    profile.region.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '${CountryCultureData.flagFor(profile.country)}  ${profile.country}',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  profile.tradition,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  profile.summary,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.85),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _AspectCard(
            icon: Icons.restaurant_rounded,
            title: 'Food',
            description: data.food,
          ),
          const SizedBox(height: 12),
          _AspectCard(
            icon: Icons.checkroom_rounded,
            title: 'Clothing',
            description: data.clothing,
          ),
          const SizedBox(height: 12),
          _AspectCard(
            icon: Icons.celebration_rounded,
            title: 'Festivals',
            description: data.festival,
          ),
          const SizedBox(height: 12),
          _AspectCard(
            icon: Icons.auto_awesome_rounded,
            title: 'Traditions',
            description: data.tradition,
          ),
        ],
      ),
    );
  }
}

class _AspectCard extends StatelessWidget {
  const _AspectCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      elevation: 0,
      color: colors.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colors.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: colors.onPrimaryContainer),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
