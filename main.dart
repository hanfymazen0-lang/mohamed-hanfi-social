import 'package:flutter/material.dart';

void main() => runApp(const HanfiSocialApp());

class HanfiSocialApp extends StatefulWidget {
  const HanfiSocialApp({super.key});
  @override
  State<HanfiSocialApp> createState() => _HanfiSocialAppState();
}

class _HanfiSocialAppState extends State<HanfiSocialApp> {
  ThemeMode themeMode = ThemeMode.light;
  bool english = false;

  void toggleTheme() => setState(() {
    themeMode = themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  });

  void toggleLanguage() => setState(() => english = !english);

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF7657E8);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mohamed Hanfi Social',
      themeMode: themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.light),
        scaffoldBackgroundColor: const Color(0xFFF8F7FC),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark),
      ),
      home: HomeScreen(
        english: english,
        onToggleLanguage: toggleLanguage,
        onToggleTheme: toggleTheme,
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final bool english;
  final VoidCallback onToggleLanguage;
  final VoidCallback onToggleTheme;
  const HomeScreen({
    super.key,
    required this.english,
    required this.onToggleLanguage,
    required this.onToggleTheme,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;
  final List<Map<String, String>> posts = [
    {'name': 'Sara Ahmed', 'handle': '@sara', 'text': 'A little moment, a lot of happiness ✨', 'time': '2h'},
    {'name': 'Omar Ali', 'handle': '@omar', 'text': 'Welcome to our new community!', 'time': '4h'},
  ];
  final Set<int> liked = {};

  String t(String ar, String en) => widget.english ? en : ar;

  @override
  Widget build(BuildContext context) {
    final pages = [
      _feed(),
      _simplePage(Icons.search, t('اكتشف', 'Explore'), t('ابحث عن أشخاص واهتمامات جديدة.', 'Find people and new interests.')),
      _simplePage(Icons.add_box_outlined, t('إنشاء منشور', 'Create post'), t('شارك صورة أو فكرة مع مجتمعك.', 'Share a photo or thought with your community.')),
      _simplePage(Icons.favorite_border, t('النشاط', 'Activity'), t('ستظهر إشعاراتك هنا.', 'Your notifications will appear here.')),
      _profile(),
    ];
    return Directionality(
      textDirection: widget.english ? TextDirection.ltr : TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('MH Social', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -0.5)),
          actions: [
            IconButton(tooltip: t('تغيير اللغة', 'Change language'), onPressed: widget.onToggleLanguage, icon: const Icon(Icons.translate)),
            IconButton(tooltip: t('تغيير المظهر', 'Toggle theme'), onPressed: widget.onToggleTheme, icon: const Icon(Icons.dark_mode_outlined)),
            IconButton(onPressed: () => _message(t('الرسائل', 'Messages')), icon: const Icon(Icons.send_outlined)),
          ],
        ),
        body: pages[tab],
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (v) => setState(() => tab = v),
          destinations: [
            NavigationDestination(icon: const Icon(Icons.home_outlined), selectedIcon: const Icon(Icons.home), label: t('الرئيسية', 'Home')),
            NavigationDestination(icon: const Icon(Icons.search), label: t('اكتشف', 'Explore')),
            NavigationDestination(icon: const Icon(Icons.add_box_outlined), label: t('نشر', 'Post')),
            NavigationDestination(icon: const Icon(Icons.favorite_border), label: t('النشاط', 'Activity')),
            NavigationDestination(icon: const Icon(Icons.person_outline), label: t('حسابي', 'Profile')),
          ],
        ),
      ),
    );
  }

  Widget _feed() => ListView(
    padding: const EdgeInsets.only(bottom: 20),
    children: [
      SizedBox(
        height: 112,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          children: [
            _story(t('قصتك', 'Your story'), const Color(0xFF7657E8), add: true),
            _story('Sara', const Color(0xFFE58AAB)),
            _story('Omar', const Color(0xFF4E9F9A)),
            _story('Mariam', const Color(0xFFE5A34D)),
            _story('Youssef', const Color(0xFF6489D8)),
          ],
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
        child: Row(children: [
          Expanded(child: Text(t('آخر المنشورات', 'Latest posts'), style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold))),
          Text('MH', style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w900)),
        ]),
      ),
      ...List.generate(posts.length, (i) => _post(i)),
    ],
  );

  Widget _story(String name, Color color, {bool add = false}) => SizedBox(
    width: 76,
    child: InkWell(
      onTap: () => _message(add ? t('إضافة قصة قريبًا', 'Add story coming soon') : '$name • ${t('قصة', 'Story')}'),
      child: Column(children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: color, width: 2.5)),
          child: CircleAvatar(radius: 27, backgroundColor: color.withValues(alpha: .16), child: Icon(add ? Icons.add : Icons.person, color: color, size: 27)),
        ),
        const SizedBox(height: 5),
        Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12)),
      ]),
    ),
  );

  Widget _post(int i) {
    final p = posts[i];
    return Card(
      margin: const EdgeInsets.fromLTRB(12, 6, 12, 12),
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        ListTile(
          leading: CircleAvatar(backgroundColor: Theme.of(context).colorScheme.primaryContainer, child: const Icon(Icons.person_outline)),
          title: Text(p['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text('${p['handle']} • ${p['time']}'),
          trailing: IconButton(onPressed: () => _message(t('خيارات المنشور', 'Post options')), icon: const Icon(Icons.more_horiz)),
        ),
        Container(
          height: 190,
          width: double.infinity,
          color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: .45),
          child: Icon(Icons.photo_outlined, size: 58, color: Theme.of(context).colorScheme.primary),
        ),
        Padding(padding: const EdgeInsets.fromLTRB(14, 10, 14, 4), child: Text(p['text']!, style: const TextStyle(fontSize: 15))),
        Row(children: [
          IconButton(onPressed: () => setState(() => liked.contains(i) ? liked.remove(i) : liked.add(i)),
            icon: Icon(liked.contains(i) ? Icons.favorite : Icons.favorite_border, color: liked.contains(i) ? Colors.red : null)),
          IconButton(onPressed: () => _message(t('التعليقات قريبًا', 'Comments coming soon')), icon: const Icon(Icons.mode_comment_outlined)),
          IconButton(onPressed: () => _message(t('المشاركة قريبًا', 'Sharing coming soon')), icon: const Icon(Icons.share_outlined)),
        ]),
      ]),
    );
  }

  Widget _profile() => ListView(padding: const EdgeInsets.all(20), children: [
    const SizedBox(height: 14),
    const Center(child: CircleAvatar(radius: 42, child: Icon(Icons.person, size: 44))),
    const SizedBox(height: 12),
    const Center(child: Text('محمد حنفي', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
    const Center(child: Text('@mohamedhanfi')),
    const SizedBox(height: 18),
    Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
      _stat('0', t('منشور', 'Posts')),
      _stat('0', t('متابع', 'Followers')),
      _stat('0', t('يتابع', 'Following')),
    ]),
    const SizedBox(height: 20),
    OutlinedButton(onPressed: () => _message(t('تعديل الملف الشخصي قريبًا', 'Edit profile coming soon')), child: Text(t('تعديل الملف الشخصي', 'Edit profile'))),
  ]);

  Widget _stat(String number, String label) => Column(children: [
    Text(number, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
    Text(label, style: const TextStyle(fontSize: 12)),
  ]);

  Widget _simplePage(IconData icon, String title, String subtitle) => Center(
    child: Padding(padding: const EdgeInsets.all(28), child: Column(
      mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 54, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 14),
        Text(title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(subtitle, textAlign: TextAlign.center),
      ],
    )),
  );

  void _message(String message) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
