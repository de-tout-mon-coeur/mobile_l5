import 'package:flutter/material.dart';

void main() {
  runApp(const EventHubApp());
}

class EventHubApp extends StatelessWidget {
  const EventHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EventHub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),
      home: const EventListScreen(),
    );
  }
}

// ==============================
// МОДЕЛЬ ДАННЫХ
// ==============================

class EventCategory {
  final String name;
  final IconData icon;
  final Color color;

  const EventCategory({
    required this.name,
    required this.icon,
    required this.color,
  });
}

class Event {
  String title;
  String description;
  String location;
  EventCategory category;
  DateTime date;
  TimeOfDay time;
  List<String> participants;
  String emoji;

  Event({
    required this.title,
    required this.description,
    required this.location,
    required this.category,
    required this.date,
    required this.time,
    required this.participants,
    required this.emoji,
  });
}

// ==============================
// КАТЕГОРИИ
// ==============================

const categories = [
  EventCategory(
    name: 'Учёба',
    icon: Icons.school,
    color: Colors.blue,
  ),
  EventCategory(
    name: 'Спорт',
    icon: Icons.sports_soccer,
    color: Colors.green,
  ),
  EventCategory(
    name: 'Развлечения',
    icon: Icons.celebration,
    color: Colors.orange,
  ),
  EventCategory(
    name: 'Работа',
    icon: Icons.work,
    color: Colors.red,
  ),
  EventCategory(
    name: 'Личное',
    icon: Icons.favorite,
    color: Colors.pink,
  ),
];

// ==============================
// НАЧАЛЬНЫЕ ДАННЫЕ
// ==============================

List<Event> events = [
  Event(
    title: 'Лекция по Flutter',
    description: 'Лабораторная работа №4. '
        'Создание приложения EventHub '
        'с использованием GridView, '
        'BottomSheet и других виджетов.',
    location: 'Аудитория 305',
    category: categories[0],
    date: DateTime.now(),
    time: const TimeOfDay(hour: 9, minute: 0),
    participants: [
      'Иванов А.',
      'Петрова Б.',
      'Сидоров В.',
    ],
    emoji: '📚',
  ),
  Event(
    title: 'Футбол с друзьями',
    description: 'Товарищеский матч 5 на 5. '
        'Не забудь форму и воду!',
    location: 'Стадион «Спартак»',
    category: categories[1],
    date: DateTime.now().add(const Duration(days: 1)),
    time: const TimeOfDay(hour: 18, minute: 30),
    participants: [
      'Команда А',
      'Команда Б',
    ],
    emoji: '⚽',
  ),
  Event(
    title: 'Кинопремьера',
    description: 'Новый фильм в IMAX. '
        'Билеты уже куплены, ряд 7.',
    location: 'Кинотеатр «Синема Парк»',
    category: categories[2],
    date: DateTime.now().add(const Duration(days: 2)),
    time: const TimeOfDay(hour: 20, minute: 0),
    participants: [
      'Аня',
      'Максим',
      'Даша',
    ],
    emoji: '🎬',
  ),
  Event(
    title: 'Митап по мобильной разработке',
    description: 'Доклады: Compose vs Flutter, '
        'архитектура чистого кода, '
        'CI/CD для мобильных приложений.',
    location: 'Коворкинг «Точка кипения»',
    category: categories[3],
    date: DateTime.now().add(const Duration(days: 3)),
    time: const TimeOfDay(hour: 19, minute: 0),
    participants: [
      'Спикер 1',
      'Спикер 2',
      '~50 участников',
    ],
    emoji: '💻',
  ),
  Event(
    title: 'День рождения Маши',
    description: 'Собираемся у Маши дома. '
        'Подарок: книга по Dart.',
    location: 'ул. Ленина, 42',
    category: categories[4],
    date: DateTime.now().add(const Duration(days: 5)),
    time: const TimeOfDay(hour: 17, minute: 0),
    participants: [
      'Маша',
      'Ваня',
      'Катя',
      'Олег',
      'Лиза',
    ],
    emoji: '🎂',
  ),
  Event(
    title: 'Защита курсовой',
    description: 'Финальная защита курсовой '
        'работы по дисциплине '
        '«Мобильная разработка».',
    location: 'Аудитория 112',
    category: categories[0],
    date: DateTime.now().add(const Duration(days: 7)),
    time: const TimeOfDay(hour: 10, minute: 0),
    participants: [
      'Группа ИСТ-21',
      'Преподаватель',
    ],
    emoji: '🎓',
  ),
];

// ==============================
// ГЛАВНЫЙ ЭКРАН
// ==============================

class EventListScreen extends StatefulWidget {
  const EventListScreen({super.key});

  @override
  State<EventListScreen> createState() => _EventListScreenState();
}

class _EventListScreenState extends State<EventListScreen> {
  String _selectedCategory = 'Все';
  bool _isSearching = false;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  List<Event> get _filteredEvents {
    List<Event> result = events;

    // фильтр категории
    if (_selectedCategory != 'Все') {
      result =
          result.where((e) => e.category.name == _selectedCategory).toList();
    }

    // поиск по названию
    if (_searchQuery.isNotEmpty) {
      result = result
          .where(
              (e) => e.title.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    return result;
  }

  // --- Форматирование даты ---
  String _formatDate(DateTime d) {
    final months = [
      '',
      'янв',
      'фев',
      'мар',
      'апр',
      'май',
      'июн',
      'июл',
      'авг',
      'сен',
      'окт',
      'ноя',
      'дек',
    ];
    return '${d.day} ${months[d.month]}';
  }

  String _formatTime(TimeOfDay t) {
    final h = t.hour.toString().padLeft(2, '0');
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Поиск событий...',
                  border: InputBorder.none,
                ),
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
              )
            : const Text('EventHub'),
        actions: [
          // КНОПКА СТАТИСТИКИ
          IconButton(
            icon: const Icon(Icons.pie_chart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const StatisticsScreen(),
                ),
              );
            },
          ),
          // кнопка поиска
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                if (_isSearching) {
                  _searchQuery = '';
                  _searchController.clear();
                }
                _isSearching = !_isSearching;
              });
            },
          ),

          // сортировка
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            onSelected: (value) {
              setState(() {
                if (value == 'date') {
                  events.sort((a, b) => a.date.compareTo(b.date));
                } else if (value == 'title') {
                  events.sort((a, b) => a.title.compareTo(b.title));
                } else if (value == 'category') {
                  events.sort(
                      (a, b) => a.category.name.compareTo(b.category.name));
                }
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'date',
                child: Text('По дате'),
              ),
              PopupMenuItem(
                value: 'title',
                child: Text('По названию'),
              ),
              PopupMenuItem(
                value: 'category',
                child: Text('По категории'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // === Фильтр по категориям ===
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            color: Theme.of(context).colorScheme.surface,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  // Чип «Все»
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: const Text('Все'),
                      avatar: const Icon(Icons.apps, size: 18),
                      selected: _selectedCategory == 'Все',
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategory = 'Все';
                        });
                      },
                    ),
                  ),
                  // Чипы категорий
                  ...categories.map(
                    (cat) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(cat.name),
                        avatar: Icon(cat.icon, size: 18),
                        selected: _selectedCategory == cat.name,
                        onSelected: (selected) {
                          setState(() {
                            _selectedCategory = selected ? cat.name : 'Все';
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // === Строка статистики ===
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Icon(Icons.event_note, size: 18, color: Colors.grey[600]),
                const SizedBox(width: 6),
                Text(
                  _selectedCategory == 'Все'
                      ? 'Всего событий: '
                          '${events.length}'
                      : '$_selectedCategory: '
                          '${_filteredEvents.length} '
                          'из ${events.length}',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // === Сетка событий ===
          Expanded(
            child: _filteredEvents.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.event_busy,
                            size: 64, color: Colors.grey[300]),
                        const SizedBox(height: 12),
                        Text(
                          'Нет событий',
                          style: TextStyle(
                            color: Colors.grey[400],
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  )
                : GridView.count(
                    crossAxisCount: 2,
                    padding: const EdgeInsets.all(12),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.85,
                    children: _filteredEvents
                        .map((event) => _buildEventCard(event))
                        .toList(),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddEventSheet(context),
        icon: const Icon(Icons.add),
        label: const Text('Событие'),
      ),
    );
  }

  // === Карточка события (с Dismissible) ===
  Widget _buildEventCard(Event event) {
    return Dismissible(
      key: ValueKey(event),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red[400],
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete, color: Colors.white, size: 32),
      ),
      onDismissed: (direction) {
        setState(() {
          events.remove(event);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${event.title} удалено'),
            action: SnackBarAction(
              label: 'Отменить',
              onPressed: () {
                setState(() {
                  events.add(event);
                });
              },
            ),
          ),
        );
      },
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EventDetailScreen(event: event),
            ),
          ).then((updated) {
            if (updated == true) {
              setState(() {});
            }
          });
        },
        child: Card(
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Цветной заголовок
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      event.category.color.withOpacity(0.7),
                      event.category.color.withOpacity(0.4),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(event.emoji, style: const TextStyle(fontSize: 32)),
                    const SizedBox(height: 4),
                    Text(
                      event.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
              // Информация
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.calendar_today,
                            size: 14, color: Colors.grey[600]),
                        const SizedBox(width: 4),
                        Text(
                          _formatDate(event.date),
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(Icons.access_time,
                            size: 14, color: Colors.grey[600]),
                        const SizedBox(width: 4),
                        Text(
                          _formatTime(event.time),
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(Icons.location_on,
                            size: 14, color: Colors.grey[600]),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            event.location,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // === BottomSheet для добавления ===
  void _showAddEventSheet(BuildContext context) {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final locationCtrl = TextEditingController();
    EventCategory selectedCat = categories[0];
    DateTime selectedDate = DateTime.now();
    TimeOfDay selectedTime = TimeOfDay.now();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Заголовок
                  Row(
                    children: [
                      const Icon(Icons.add_circle, color: Colors.deepPurple),
                      const SizedBox(width: 8),
                      const Text(
                        'Новое событие',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => Navigator.pop(ctx),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Название
                  TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Название',
                      prefixIcon: Icon(Icons.title),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Место
                  TextField(
                    controller: locationCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Место',
                      prefixIcon: Icon(Icons.location_on),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Категория (Dropdown)
                  DropdownButtonFormField<EventCategory>(
                    value: selectedCat,
                    decoration: const InputDecoration(
                      labelText: 'Категория',
                      prefixIcon: Icon(Icons.category),
                      border: OutlineInputBorder(),
                    ),
                    items: categories
                        .map((cat) => DropdownMenuItem(
                              value: cat,
                              child: Row(
                                children: [
                                  Icon(cat.icon, size: 20, color: cat.color),
                                  const SizedBox(width: 8),
                                  Text(cat.name),
                                ],
                              ),
                            ))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setSheetState(() {
                          selectedCat = val;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 12),

                  // Дата и время
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            final d = await showDatePicker(
                              context: ctx,
                              initialDate: selectedDate,
                              firstDate: DateTime.now(),
                              lastDate:
                                  DateTime.now().add(const Duration(days: 365)),
                            );
                            if (d != null) {
                              setSheetState(() {
                                selectedDate = d;
                              });
                            }
                          },
                          icon: const Icon(Icons.calendar_today),
                          label: Text(
                            '${selectedDate.day}.'
                            '${selectedDate.month}.'
                            '${selectedDate.year}',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            final t = await showTimePicker(
                              context: ctx,
                              initialTime: selectedTime,
                            );
                            if (t != null) {
                              setSheetState(() {
                                selectedTime = t;
                              });
                            }
                          },
                          icon: const Icon(Icons.access_time),
                          label: Text(
                            '${selectedTime.hour.toString().padLeft(2, "0")}:'
                            '${selectedTime.minute.toString().padLeft(2, "0")}',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Кнопка
                  FilledButton.icon(
                    onPressed: () {
                      if (titleCtrl.text.isNotEmpty) {
                        setState(() {
                          events.add(Event(
                            title: titleCtrl.text,
                            description: descCtrl.text.isNotEmpty
                                ? descCtrl.text
                                : 'Без описания',
                            location: locationCtrl.text.isNotEmpty
                                ? locationCtrl.text
                                : 'Не указано',
                            category: selectedCat,
                            date: selectedDate,
                            time: selectedTime,
                            participants: [],
                            emoji: '📌',
                          ));
                        });
                        Navigator.pop(ctx);
                      }
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('Создать событие'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

// ==============================
// ЭКРАН ДЕТАЛЕЙ СОБЫТИЯ
// ==============================

class EventDetailScreen extends StatefulWidget {
  final Event event;

  const EventDetailScreen({
    super.key,
    required this.event,
  });

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  Event get event => widget.event;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(event.title),
        backgroundColor: event.category.color.withOpacity(0.3),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _showEditEventSheet(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- Баннер ---
            Container(
              height: 180,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    event.category.color.withOpacity(0.6),
                    event.category.color.withOpacity(0.2),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  // Эмодзи фон
                  Positioned(
                    right: 20,
                    bottom: 10,
                    child: Text(
                      event.emoji,
                      style: TextStyle(
                        fontSize: 100,
                        color: Colors.white.withOpacity(0.3),
                      ),
                    ),
                  ),
                  // Контент
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                event.category.icon,
                                size: 16,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                event.category.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          event.title,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // --- Дата, время, место ---
            Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _infoRow(
                        Icons.calendar_today,
                        'Дата',
                        '${event.date.day}.'
                            '${event.date.month}.'
                            '${event.date.year}',
                        event.category.color,
                      ),
                      const Divider(),
                      _infoRow(
                        Icons.access_time,
                        'Время',
                        '${event.time.hour.toString().padLeft(2, "0")}:'
                            '${event.time.minute.toString().padLeft(2, "0")}',
                        event.category.color,
                      ),
                      const Divider(),
                      _infoRow(
                        Icons.location_on,
                        'Место',
                        event.location,
                        event.category.color,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // --- Раскрываемое описание ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ExpansionTile(
                  leading: Icon(Icons.description, color: event.category.color),
                  title: const Text(
                    'Описание',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  initiallyExpanded: true,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        event.description,
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),

            // --- Раскрываемые участники ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ExpansionTile(
                  leading: Icon(Icons.people, color: event.category.color),
                  title: Text(
                    'Участники '
                    '(${event.participants.length})',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  children: [
                    ...event.participants.map(
                      (name) => ListTile(
                        leading: CircleAvatar(
                          backgroundColor:
                              event.category.color.withOpacity(0.2),
                          child: Text(
                            name[0],
                            style: TextStyle(
                              color: event.category.color,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Text(name),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  void _showEditEventSheet(BuildContext context) {
    final titleCtrl = TextEditingController(text: event.title);
    final locationCtrl = TextEditingController(text: event.location);

    EventCategory selectedCat = event.category;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.edit),
                      const SizedBox(width: 8),
                      const Text(
                        'Редактировать событие',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(ctx),
                      )
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Название',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: locationCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Место',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<EventCategory>(
                    value: selectedCat,
                    decoration: const InputDecoration(
                      labelText: 'Категория',
                      border: OutlineInputBorder(),
                    ),
                    items: categories
                        .map((cat) => DropdownMenuItem(
                              value: cat,
                              child: Text(cat.name),
                            ))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setSheetState(() {
                          selectedCat = val;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    icon: const Icon(Icons.save),
                    label: const Text('Сохранить'),
                    onPressed: () {
                      setState(() {
                        event.title = titleCtrl.text;
                        event.location = locationCtrl.text;
                        event.category = selectedCat;
                      });

                      Navigator.pop(ctx);
                      Navigator.pop(context, true);
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _infoRow(IconData icon, String label, String value, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[500],
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ==============================
// ЭКРАН СТАТИСТИКИ
// ==============================

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final totalCount = events.length;

    // ближайшее событие
    Event? nearest;
    if (events.isNotEmpty) {
      events.sort((a, b) => a.date.compareTo(b.date));
      nearest = events.first;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Статистика'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ===== ОБЩАЯ СТАТИСТИКА =====

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.event),
                      const SizedBox(width: 8),
                      Text(
                        'Всего событий: $totalCount',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (nearest != null)
                    Row(
                      children: [
                        const Icon(Icons.schedule),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Ближайшее: ${nearest.title}',
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            'Категории',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          // ===== КАТЕГОРИИ =====

          ...categories.map((category) {
            final categoryCount =
                events.where((e) => e.category == category).length;

            final percent = totalCount == 0 ? 0.0 : categoryCount / totalCount;

            return Card(
              child: ListTile(
                leading: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 60,
                      height: 60,
                      child: CircularProgressIndicator(
                        value: percent,
                        strokeWidth: 6,
                        color: category.color,
                        backgroundColor: Colors.grey[200],
                      ),
                    ),
                    Text(
                      '$categoryCount',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                title: Text(category.name),
                subtitle: LinearProgressIndicator(
                  value: percent,
                  color: category.color,
                  backgroundColor: Colors.grey[200],
                ),
              ),
            );
          }),

          const SizedBox(height: 20),

          const Text(
            'Ближайшие события',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // ===== 3 БЛИЖАЙШИХ СОБЫТИЯ =====

          ...events.take(3).map(
                (event) => Card(
                  child: ExpansionTile(
                    leading: Text(
                      event.emoji,
                      style: const TextStyle(fontSize: 24),
                    ),
                    title: Text(event.title),
                    subtitle: Text(event.location),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(event.description),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
