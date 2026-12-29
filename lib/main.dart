import 'package:flutter/material.dart';

void main() => runApp(const LammaApp());

const navy = Color(0xFF07111F);
const panel = Color(0xFF101E30);
const blue = Color(0xFF249BFF);

class LammaApp extends StatelessWidget {
  const LammaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'لمة عراقية',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: navy,
        colorScheme: ColorScheme.fromSeed(seedColor: blue, brightness: Brightness.dark),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class Post {
  Post({required this.name, required this.city, required this.text, this.likes = 0, this.liked = false});
  final String name;
  final String city;
  final String text;
  int likes;
  bool liked;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;
  final composer = TextEditingController();
  final posts = <Post>[
    Post(name: 'أحمد العراقي', city: 'بغداد', text: 'هلا بأهل لَمّة العراق ❤️ شنو أخباركم اليوم؟', likes: 12),
    Post(name: 'زينب', city: 'البصرة', text: 'أجمل شيء أن نلتقي بأهلنا من كل المحافظات 🇮🇶', likes: 8),
    Post(name: 'مصطفى', city: 'نينوى', text: 'منو عنده اقتراح لمكان سياحي حلو بالعراق؟', likes: 5),
  ];

  void addPost() {
    final value = composer.text.trim();
    if (value.isEmpty) return;
    setState(() {
      posts.insert(0, Post(name: 'عضو جديد', city: 'العراق', text: value));
      composer.clear();
      tab = 0;
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تمت إضافة المنشور في النسخة التجريبية')));
  }

  @override
  void dispose() {
    composer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titles = ['الرئيسية', 'المجموعات', 'إضافة منشور', 'الإشعارات', 'حسابي'];
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: navy,
          title: Row(children: [
            Container(width: 34, height: 34, decoration: BoxDecoration(color: blue, borderRadius: BorderRadius.circular(11)), child: const Icon(Icons.groups_rounded, color: Colors.white)),
            const SizedBox(width: 10),
            const Text('لمة عراقية', style: TextStyle(fontWeight: FontWeight.w800)),
          ]),
          actions: [IconButton(onPressed: () => setState(() => tab = 3), icon: const Icon(Icons.notifications_none_rounded))],
        ),
        body: IndexedStack(index: tab, children: [
          _feed(), _groups(), _compose(), _notifications(), _profile(),
        ]),
        bottomNavigationBar: NavigationBar(
          backgroundColor: panel,
          selectedIndex: tab,
          onDestinationSelected: (v) => setState(() => tab = v),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
            NavigationDestination(icon: Icon(Icons.groups_outlined), selectedIcon: Icon(Icons.groups), label: 'المجموعات'),
            NavigationDestination(icon: Icon(Icons.add_circle_outline), selectedIcon: Icon(Icons.add_circle), label: 'نشر'),
            NavigationDestination(icon: Icon(Icons.notifications_none), selectedIcon: Icon(Icons.notifications), label: 'التنبيهات'),
            NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'حسابي'),
          ],
        ),
      ),
    );
  }

  Widget _feed() => ListView(padding: const EdgeInsets.all(16), children: [
    Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF123B67), Color(0xFF10243B)]), borderRadius: BorderRadius.circular(20)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('أهلاً بيك بلمة عراقية 🇮🇶', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)), SizedBox(height: 6), Text('مساحة تجمع العراقيين من كل المحافظات.')]),),
    const SizedBox(height: 16),
    _sectionTitle('آخر المنشورات'),
    ...posts.map(_postCard),
  ]);

  Widget _postCard(Post post) => Container(
    margin: const EdgeInsets.only(top: 12), padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white10)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [CircleAvatar(backgroundColor: blue.withOpacity(.2), child: const Icon(Icons.person, color: blue)), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(post.name, style: const TextStyle(fontWeight: FontWeight.bold)), Text(post.city, style: const TextStyle(color: Colors.white60, fontSize: 12))])), const Icon(Icons.more_horiz, color: Colors.white54)]),
      const SizedBox(height: 13), Text(post.text, style: const TextStyle(fontSize: 15, height: 1.5)),
      const Divider(height: 24, color: Colors.white10),
      Row(children: [IconButton(onPressed: () => setState(() { post.liked = !post.liked; post.likes += post.liked ? 1 : -1; }), icon: Icon(post.liked ? Icons.favorite : Icons.favorite_border, color: post.liked ? Colors.pinkAccent : Colors.white70)), Text('${post.likes}'), const SizedBox(width: 20), const Icon(Icons.mode_comment_outlined, size: 20, color: Colors.white70), const SizedBox(width: 6), const Text('تعليق'), const Spacer(), const Icon(Icons.share_outlined, size: 20, color: Colors.white70)]),
    ]),
  );

  Widget _groups() => ListView(padding: const EdgeInsets.all(16), children: [
    _sectionTitle('مجتمعات المحافظات'),
    for (final item in ['بغداد', 'البصرة', 'نينوى', 'أربيل', 'النجف', 'كربلاء', 'ذي قار', 'الأنبار'])
      Card(color: panel, child: ListTile(leading: const CircleAvatar(backgroundColor: Color(0xFF173B5E), child: Icon(Icons.location_city, color: blue)), title: Text('مجتمع $item'), subtitle: const Text('تواصل وشارك أهل محافظتك'), trailing: const Icon(Icons.arrow_forward_ios, size: 15))),
  ]);

  Widget _compose() => ListView(padding: const EdgeInsets.all(16), children: [
    _sectionTitle('شنو تحب تشارك ويانه؟'),
    TextField(controller: composer, minLines: 5, maxLines: 9, decoration: InputDecoration(hintText: 'اكتب منشورك هنا...', filled: true, fillColor: panel, border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none))),
    const SizedBox(height: 14),
    FilledButton.icon(onPressed: addPost, icon: const Icon(Icons.send), label: const Text('نشر المنشور'), style: FilledButton.styleFrom(backgroundColor: blue, padding: const EdgeInsets.all(15))),
    const SizedBox(height: 10), const Text('ملاحظة: النشر هنا تجريبي ومحلي على الجهاز فقط.', style: TextStyle(color: Colors.white54)),
  ]);

  Widget _notifications() => ListView(padding: const EdgeInsets.all(16), children: [
    _sectionTitle('الإشعارات'),
    const Card(color: panel, child: ListTile(leading: Icon(Icons.favorite, color: Colors.pinkAccent), title: Text('أهلاً بك في لمة عراقية'), subtitle: Text('هذه مساحة الإشعارات التجريبية.'))),
  ]);

  Widget _profile() => ListView(padding: const EdgeInsets.all(16), children: [
    Center(child: Column(children: [const CircleAvatar(radius: 42, backgroundColor: Color(0xFF173B5E), child: Icon(Icons.person, size: 44, color: blue)), const SizedBox(height: 12), const Text('زائر لمة عراقية', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), const Text('حساب تجريبي', style: TextStyle(color: Colors.white54))])),
    const SizedBox(height: 24),
    const Card(color: panel, child: ListTile(leading: Icon(Icons.info_outline, color: blue), title: Text('حول التطبيق'), subtitle: Text('نسخة أولية تجريبية وليست متصلة بسيرفر.'))),
  ]);

  Widget _sectionTitle(String value) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(value, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)));
}
