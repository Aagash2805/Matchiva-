import '../models/country_culture_profile.dart';

class CountryCultureData {
  const CountryCultureData._();

  static const Map<String, String> flags = {
    'India': '🇮🇳',
    'Japan': '🇯🇵',
    'China': '🇨🇳',
    'Singapore': '🇸🇬',
    'Sri Lanka': '🇱🇰',
    'Nepal': '🇳🇵',
    'Greece': '🇬🇷',
    'Italy': '🇮🇹',
    'Spain': '🇪🇸',
    'Germany': '🇩🇪',
    'Netherlands': '🇳🇱',
    'United Kingdom': '🇬🇧',
    'Morocco': '🇲🇦',
    'Kenya': '🇰🇪',
    'Egypt': '🇪🇬',
    'Mexico': '🇲🇽',
    'Peru': '🇵🇪',
    'Brazil': '🇧🇷',
    'United States': '🇺🇸',
    'Australia': '🇦🇺',
    'International': '🌍',
  };

  static String flagFor(String country) => flags[country] ?? '🌐';

  static const List<String> regions = [
    'All',
    'Global',
    'Asia',
    'Europe',
    'Africa',
    'Americas',
    'Oceania',
  ];

  static const List<CountryCultureProfile> profiles = [
    CountryCultureProfile(
      country: 'India',
      region: 'Asia',
      tradition: 'Stepwells & Tankas',
      summary:
          'Ancient underground cisterns and carved stepwells store monsoon rain '
          'for dry summers across Rajasthan, Gujarat, and Tamil Nadu.',
      keyPractice: 'Rooftop-to-tanka channels and community recharge pits',
      highlightStat: 'Mandatory in many urban buildings',
    ),
    CountryCultureProfile(
      country: 'Japan',
      region: 'Asia',
      tradition: 'Roji & Rain Gardens',
      summary:
          'Urban temples and modern homes blend rain chains (kusari-doi) with '
          'underground storage to ease flood runoff and supply emergency water.',
      keyPractice: 'Decorative rain chains leading to courtyard basins',
      highlightStat: 'Widely used for disaster resilience',
    ),
    CountryCultureProfile(
      country: 'China',
      region: 'Asia',
      tradition: '1-2-1 Cellar Program',
      summary:
          'Arid regions in Gansu pioneered courtyard rain collection paired with '
          'lined underground cellars to sustain family farms.',
      keyPractice: 'Concrete courtyard catchments feeding sealed cisterns',
      highlightStat: 'Millions of rural families supported',
    ),
    CountryCultureProfile(
      country: 'Singapore',
      region: 'Asia',
      tradition: 'Urban Sky-Catchment',
      summary:
          'High-density planning integrates rooftop gardens, bioswales, and '
          'drains that turn nearly every city block into a watershed.',
      keyPractice: 'ABC Waters design with vegetated retention roofs',
      highlightStat: 'Two-thirds of island acts as catchment',
    ),
    CountryCultureProfile(
      country: 'Sri Lanka',
      region: 'Asia',
      tradition: 'Village Tank Cascade',
      summary:
          'Interconnected reservoirs (wewas) capture seasonal rain and slowly '
          'release water downstream for paddy fields and wildlife.',
      keyPractice: 'Multi-tier tank cascades with forest buffers',
      highlightStat: 'Over 2,000 years of continuous heritage',
    ),
    CountryCultureProfile(
      country: 'Nepal',
      region: 'Asia',
      tradition: 'Dhunge Dhara & Rain Jars',
      summary:
          'Hill communities pair traditional stone water spouts with rooftop '
          'ferrocement jars to bridge dry pre-monsoon months.',
      keyPractice: 'Household ferrocement tanks with leaf screens',
      highlightStat: 'Essential in mountain settlements',
    ),
    CountryCultureProfile(
      country: 'Greece',
      region: 'Europe',
      tradition: 'Island Cisterns',
      summary:
          'Whitewashed Cycladic homes feature flat roofs sloped cleanly toward '
          'lime-washed underground cisterns to preserve scarce summer water.',
      keyPractice: 'Lime-coated storage vaults under courtyards',
      highlightStat: 'Core island survival practice',
    ),
    CountryCultureProfile(
      country: 'Italy',
      region: 'Europe',
      tradition: 'Venetian Wells (Pozzi)',
      summary:
          'Historic squares across Venice functioned as sand-filtered rain '
          'catchments draining into central stone wellheads.',
      keyPractice: 'Sub-pavement sand filtration into sealed wells',
      highlightStat: 'Engineered for salt-water surroundings',
    ),
    CountryCultureProfile(
      country: 'Spain',
      region: 'Europe',
      tradition: 'Aljibes',
      summary:
          'Andalusian courtyards use tiled roofs and vaulted brick cisterns '
          'called aljibes to store winter rain for gardens and cooling.',
      keyPractice: 'Shaded courtyard cisterns beneath tile roofs',
      highlightStat: 'Centuries-old Mediterranean architecture',
    ),
    CountryCultureProfile(
      country: 'Germany',
      region: 'Europe',
      tradition: 'Dual-Pipe Homes',
      summary:
          'Modern German residences routinely pair underground rainwater tanks '
          'with separate indoor plumbing for laundry and flushing.',
      keyPractice: 'Automated dual-system household filtration',
      highlightStat: 'Strong municipal fee incentives',
    ),
    CountryCultureProfile(
      country: 'Netherlands',
      region: 'Europe',
      tradition: 'Polder & Blue Roofs',
      summary:
          'Low-lying cities use blue-green roofs and permeable plazas to buffer '
          'cloudbursts and gradually release clean rainwater.',
      keyPractice: 'Detention roofs and sunken rain squares',
      highlightStat: 'Leader in urban flood adaptation',
    ),
    CountryCultureProfile(
      country: 'United Kingdom',
      region: 'Europe',
      tradition: 'Garden Water Butts',
      summary:
          'Backyard barrels attached to downspout diverters are a staple of '
          'British gardening and sustainable home maintenance.',
      keyPractice: 'Downspout diverters feeding linked garden butts',
      highlightStat: 'Reduces peak summer mains demand',
    ),
    CountryCultureProfile(
      country: 'Morocco',
      region: 'Africa',
      tradition: 'Matfia Cisterns',
      summary:
          'Dry regions construct plastered underground reservoirs that collect '
          'infrequent storm runoff from compacted earth and stone roofs.',
      keyPractice: 'Tadelakt-style waterproofed underground vaults',
      highlightStat: 'Built for arid and semi-arid climates',
    ),
    CountryCultureProfile(
      country: 'Kenya',
      region: 'Africa',
      tradition: 'Sand Dams & Roof Tanks',
      summary:
          'Rural communities combine corrugated metal roof harvesting with '
          'seasonal river sand dams that keep water clean underground.',
      keyPractice: 'Metal roof gutters into plastic or masonry tanks',
      highlightStat: 'Dramatically reduces daily water walks',
    ),
    CountryCultureProfile(
      country: 'Egypt',
      region: 'Africa',
      tradition: 'Desert Cisterns',
      summary:
          'Along the Mediterranean coast, Bedouin heritage includes rock-cut '
          'cisterns fed by small stone diversion walls across slopes.',
      keyPractice: 'Rock-cut cisterns with hillside runoff channels',
      highlightStat: 'Supports coastal agriculture in low rain',
    ),
    CountryCultureProfile(
      country: 'Mexico',
      region: 'Americas',
      tradition: 'Isla Urbana Harvesting',
      summary:
          'Urban neighborhoods use compact rooftop systems with first-flush '
          'diverters to supplement intermittent municipal supply.',
      keyPractice: 'First-flush diverters with carbon/sediment filters',
      highlightStat: 'Growing rapidly in Mexico City',
    ),
    CountryCultureProfile(
      country: 'Peru',
      region: 'Americas',
      tradition: 'Amunas (Water Sowing)',
      summary:
          'Andean communities channel highland storm runoff into porous stone '
          'infiltration trenches so springs flow reliably months later.',
      keyPractice: 'Highland stone canals feeding natural aquifers',
      highlightStat: 'Pre-Inca nature-based infrastructure',
    ),
    CountryCultureProfile(
      country: 'Brazil',
      region: 'Americas',
      tradition: 'One Million Cisterns',
      summary:
          'Semi-arid Northeast Brazil scaled simple household plate cisterns '
          'so families can safely store seasonal rain for drinking.',
      keyPractice: 'Concrete plate cisterns linked to home roofs',
      highlightStat: 'Landmark community water program',
    ),
    CountryCultureProfile(
      country: 'United States',
      region: 'Americas',
      tradition: 'Bioswales & Ranch Tanks',
      summary:
          'Dry western states rely on large steel catchment tanks while cities '
          'invest in curbside rain gardens to protect local waterways.',
      keyPractice: 'Curb-cut rain gardens and galvanized cisterns',
      highlightStat: 'Popular across Texas and the Southwest',
    ),
    CountryCultureProfile(
      country: 'Australia',
      region: 'Oceania',
      tradition: 'Outback Rain Tanks',
      summary:
          'Rainwater tanks are an iconic part of rural and suburban homes, '
          'providing resilience through prolonged drought cycles.',
      keyPractice: 'High-capacity Colorbond steel roof tanks',
      highlightStat: 'Installed in over 1 in 4 homes',
    ),
    CountryCultureProfile(
      country: 'International',
      region: 'Global',
      tradition: 'Shared World Water Heritage',
      summary:
          'Across continents, cultures unite around preserving clean water '
          'through rooftop harvesting, rain gardens, and community conservation.',
      keyPractice: 'Cross-cultural rooftop catchment and groundwater recharge',
      highlightStat: 'UN World Water Day celebrated globally on March 22',
    ),
  ];
}
