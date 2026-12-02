import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Генератор',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const DeckGeneratorPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

enum DeckMode { classic, nulls }

enum CardType {
  tank,
  miniTank,
  winCondition,
  support,
  swarm,
  building,
  spell,
}

class CardData {
  final int id;
  final String name;
  final CardType type;

  CardData(this.id, this.name, this.type);
}

class DeckGeneratorPage extends StatefulWidget {
  const DeckGeneratorPage({super.key});

  @override
  State<DeckGeneratorPage> createState() => _DeckGeneratorPageState();
}

class _DeckGeneratorPageState extends State<DeckGeneratorPage> {
  DeckMode currentMode = DeckMode.classic;

  // === НАСТРОЙКИ ===
  int buildingsCount = 1;
  int spellsCount = 2;
  int tanksCount = 1;
  int miniTanksCount = 1;
  int winConditionsCount = 1;

  final List<CardData> allCards = [
    // === TANKS ===
    CardData(26000003, "Giant", CardType.tank),
    CardData(26000004, "P.E.K.K.A", CardType.tank),
    CardData(26000009, "Golem", CardType.tank),
    CardData(26000020, "Giant Skeleton", CardType.tank),
    CardData(26000024, "Royal Giant", CardType.tank),
    CardData(26000055, "Mega Knight", CardType.tank),
    CardData(26000060, "Goblin Giant", CardType.tank),
    CardData(26000074, "Electro Giant", CardType.tank),
    CardData(26000029, "Lava Hound", CardType.tank),

    // === MINI TANKS ===
    CardData(26000000, "Knight", CardType.miniTank),
    CardData(26000011, "Valkyrie", CardType.miniTank),
    CardData(26000018, "Mini P.E.K.K.A", CardType.miniTank),
    CardData(26000027, "Dark Prince", CardType.miniTank),
    CardData(26000035, "Lumberjack", CardType.miniTank),
    CardData(26000038, "Ice Golem", CardType.miniTank),
    CardData(26000046, "Bandit", CardType.miniTank),
    CardData(26000050, "Royal Ghost", CardType.miniTank),
    CardData(26000068, "Battle Healer", CardType.miniTank),
    CardData(26000016, "Prince", CardType.miniTank),
    CardData(26000087, "Berserker", CardType.miniTank),

    // === WIN CONDITIONS ===
    CardData(26000006, "Balloon", CardType.winCondition),
    CardData(26000021, "Hog Rider", CardType.winCondition),
    CardData(26000032, "Miner", CardType.winCondition),
    CardData(26000036, "Battle Ram", CardType.winCondition),
    CardData(26000051, "Ram Rider", CardType.winCondition),
    CardData(26000056, "Skeleton Barrel", CardType.winCondition),
    CardData(26000058, "Wall Breakers", CardType.winCondition),
    CardData(28000004, "Goblin Barrel", CardType.winCondition),
    CardData(27000013, "Goblin Drill", CardType.winCondition),
    CardData(26000067, "Elixir Golem", CardType.winCondition),

    // === SUPPORT / RANGED ===
    CardData(26000001, "Archers", CardType.support),
    CardData(26000005, "Minions", CardType.support),
    CardData(26000007, "Witch", CardType.support),
    CardData(26000014, "Musketeer", CardType.support),
    CardData(26000015, "Baby Dragon", CardType.support),
    CardData(26000017, "Wizard", CardType.support),
    CardData(26000023, "Ice Wizard", CardType.support),
    CardData(26000026, "Princess", CardType.support),
    CardData(26000034, "Bowler", CardType.support),
    CardData(26000037, "Inferno Dragon", CardType.support),
    CardData(26000039, "Mega Minion", CardType.support),
    CardData(26000040, "Dart Goblin", CardType.support),
    CardData(26000042, "Electro Wizard", CardType.support),
    CardData(26000044, "Hunter", CardType.support),
    CardData(26000045, "Executioner", CardType.support),
    CardData(26000048, "Night Witch", CardType.support),
    CardData(26000057, "Flying Machine", CardType.support),
    CardData(26000062, "Magic Archer", CardType.support),
    CardData(26000063, "Electro Dragon", CardType.support),
    CardData(26000064, "Firecracker", CardType.support),
    CardData(26000069, "Skeleton Dragons", CardType.support),
    CardData(26000072, "Mother Witch", CardType.support),
    CardData(26000077, "Phoenix", CardType.support),

    // === SWARM / CYCLE ===
    CardData(26000002, "Goblins", CardType.swarm),
    CardData(26000008, "Barbarians", CardType.swarm),
    CardData(26000010, "Skeletons", CardType.swarm),
    CardData(26000012, "Skeleton Army", CardType.swarm),
    CardData(26000013, "Bomber", CardType.swarm),
    CardData(26000019, "Spear Goblins", CardType.swarm),
    CardData(26000022, "Minion Horde", CardType.swarm),
    CardData(26000025, "Guards", CardType.swarm),
    CardData(26000030, "Ice Spirit", CardType.swarm),
    CardData(26000031, "Fire Spirit", CardType.swarm),
    CardData(26000041, "Goblin Gang", CardType.swarm),
    CardData(26000043, "Elite Barbarians", CardType.swarm),
    CardData(26000049, "Bats", CardType.swarm),
    CardData(26000052, "Zappies", CardType.swarm),
    CardData(26000053, "Rascals", CardType.swarm),
    CardData(26000059, "Royal Recruits", CardType.swarm),
    CardData(26000073, "Electro Spirit", CardType.swarm),

    // === BUILDINGS ===
    CardData(27000000, "Cannon", CardType.building),
    CardData(27000001, "Goblin Hut", CardType.building),
    CardData(27000002, "Mortar", CardType.building),
    CardData(27000003, "Inferno Tower", CardType.building),
    CardData(27000004, "Bomb Tower", CardType.building),
    CardData(27000005, "Barbarian Hut", CardType.building),
    CardData(27000006, "Tesla", CardType.building),
    CardData(27000007, "Elixir Collector", CardType.building),
    CardData(27000008, "X-Bow", CardType.building),
    CardData(27000009, "Tombstone", CardType.building),
    CardData(27000010, "Furnace", CardType.building),
    CardData(27000012, "Goblin Cage", CardType.building),

    // === SPELLS ===
    CardData(28000000, "Fireball", CardType.spell),
    CardData(28000001, "Arrows", CardType.spell),
    CardData(28000002, "Rage", CardType.spell),
    CardData(28000003, "Rocket", CardType.spell),
    CardData(28000005, "Freeze", CardType.spell),
    CardData(28000006, "Mirror", CardType.spell),
    CardData(28000007, "Lightning", CardType.spell),
    CardData(28000008, "Zap", CardType.spell),
    CardData(28000009, "Poison", CardType.spell),
    CardData(28000010, "Graveyard", CardType.spell),
    CardData(28000011, "The Log", CardType.spell),
    CardData(28000012, "Tornado", CardType.spell),
    CardData(28000013, "Clone", CardType.spell),
    CardData(28000014, "Earthquake", CardType.spell),
    CardData(28000015, "Barbarian Barrel", CardType.spell),
    CardData(28000016, "Heal Spirit", CardType.spell),
    CardData(28000017, "Giant Snowball", CardType.spell),
    CardData(28000018, "Royal Delivery", CardType.spell),
    CardData(28000019, "Goblin Curse", CardType.spell),
    CardData(28000020, "Vines", CardType.spell),
  ];

  List<CardData> currentDeck = [];
  String deckLink = "";

  @override
  void initState() {
    super.initState();
    generateRandomDeck();
  }

  void generateRandomDeck() {
    final random = Random();
    List<CardData> selected = [];

    List<CardData> pickFrom(CardType type, int count) {
      final pool = allCards.where((c) => c.type == type).toList()..shuffle(random);
      return pool.take(count).toList();
    }

    selected.addAll(pickFrom(CardType.building, buildingsCount));
    selected.addAll(pickFrom(CardType.spell, spellsCount));
    selected.addAll(pickFrom(CardType.tank, tanksCount));
    selected.addAll(pickFrom(CardType.miniTank, miniTanksCount));
    selected.addAll(pickFrom(CardType.winCondition, winConditionsCount));

    int remaining = 8 - selected.length;
    if (remaining > 0) {
      final supportPool = allCards
          .where((c) => c.type == CardType.support || c.type == CardType.swarm)
          .where((c) => !selected.any((s) => s.id == c.id))
          .toList()
        ..shuffle(random);

      selected.addAll(supportPool.take(remaining));
    }

    while (selected.length < 8) {
      final extra = allCards.where((c) => !selected.any((s) => s.id == c.id)).toList()
        ..shuffle(random);
      if (extra.isEmpty) break;
      selected.add(extra.first);
    }

    currentDeck = selected.take(8).toList()..shuffle(random);
    _updateLink();
  }

  void _updateLink() {
    final ids = currentDeck.map((c) => c.id.toString()).join(";");

    if (currentMode == DeckMode.classic) {
      deckLink = "https://link.clashroyale.com/deck/en?deck=$ids";
    } else {
      deckLink =
          "https://royale.link.nulls.gg/ru?nullsroyale://copyDeck?deck=$ids&slots=0;0;0;0;0;0;0;0&tt=159000000&id=RANDOMDECK";
    }

    setState(() {});
  }

  void changeMode(DeckMode mode) {
    currentMode = mode;
    _updateLink();
  }

  Future<void> openLink() async {
    final uri = Uri.parse(deckLink);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void copyLink() {
    Clipboard.setData(ClipboardData(text: deckLink));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Ссылка скопирована")),
    );
  }

  void openSettings() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            Widget buildSlider(String title, int value, int min, int max, Function(int) onChanged) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(title, style: const TextStyle(fontSize: 16)),
                      Text("$value", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Slider(
                    value: value.toDouble(),
                    min: min.toDouble(),
                    max: max.toDouble(),
                    divisions: max - min,
                    label: "$value",
                    onChanged: (v) {
                      setModalState(() => onChanged(v.round()));
                    },
                  ),
                  const SizedBox(height: 8),
                ],
              );
            }

            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("Настройки генерации", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  buildSlider("Здания", buildingsCount, 0, 3, (v) => buildingsCount = v),
                  buildSlider("Заклинания", spellsCount, 0, 4, (v) => spellsCount = v),
                  buildSlider("Танки", tanksCount, 0, 2, (v) => tanksCount = v),
                  buildSlider("Мини-танки", miniTanksCount, 0, 3, (v) => miniTanksCount = v),
                  buildSlider("Винкондишены", winConditionsCount, 0, 2, (v) => winConditionsCount = v),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      generateRandomDeck();
                    },
                    child: const Text("Применить и сгенерировать"),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Генератор"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: openSettings,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SegmentedButton<DeckMode>(
              segments: const [
                ButtonSegment(value: DeckMode.classic, label: Text("Classic"), icon: Icon(Icons.sports_esports)),
                ButtonSegment(value: DeckMode.nulls, label: Text("Nulls"), icon: Icon(Icons.cloud)),
              ],
              selected: {currentMode},
              onSelectionChanged: (s) => changeMode(s.first),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 3.0,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: currentDeck.length,
                itemBuilder: (context, index) {
                  final card = currentDeck[index];
                  return Card(
                    child: Center(
                      child: Text(
                        card.name,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            SelectableText(deckLink, style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: generateRandomDeck,
                    icon: const Icon(Icons.shuffle),
                    label: const Text("Новая колода"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: openLink,
                    icon: const Icon(Icons.open_in_new),
                    label: Text(currentMode == DeckMode.classic ? "Открыть" : "Nulls"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: currentMode == DeckMode.classic ? Colors.blue : Colors.deepPurple,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: copyLink,
                icon: const Icon(Icons.copy),
                label: const Text("Скопировать ссылку"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
