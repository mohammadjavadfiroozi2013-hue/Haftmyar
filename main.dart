import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() => runApp(const HaftmyarApp());

const ink = Color(0xFF17233C);
const blue = Color(0xFF4361EE);
const pale = Color(0xFFF4F6FB);
const muted = Color(0xFF7B8498);

class HaftmyarApp extends StatelessWidget {
  const HaftmyarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'هفتم‌یار',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: pale,
        colorScheme: ColorScheme.fromSeed(seedColor: blue, surface: Colors.white),
        fontFamily: 'Roboto',
        cardTheme: CardTheme(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          margin: EdgeInsets.zero,
        ),
      ),
      locale: const Locale('fa'),
      supportedLocales: const [Locale('fa'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: const Directionality(textDirection: TextDirection.rtl, child: HomePage()),
    );
  }
}

class Subject {
  final String name;
  final String icon;
  final Color color;
  final int progress;
  const Subject(this.name, this.icon, this.color, this.progress);
}

const subjects = [
  Subject('ریاضی', '∑', Color(0xFFEAF0FF), 42),
  Subject('علوم', '⚗', Color(0xFFE8F7F1), 68),
  Subject('فارسی', 'آ', Color(0xFFFFF1E8), 35),
  Subject('مطالعات اجتماعی', '⌖', Color(0xFFF1ECFF), 54),
  Subject('عربی', 'ض', Color(0xFFFFF0F3), 72),
  Subject('زبان انگلیسی', 'A', Color(0xFFEAF7FA), 28),
  Subject('پیام‌های آسمان', '☼', Color(0xFFFFF7E5), 61),
  Subject('قرآن', '۞', Color(0xFFEAF6EA), 80),
  Subject('نگارش', '✎', Color(0xFFF3EDFF), 30),
  Subject('کار و فناوری', '⌘', Color(0xFFEAF0F5), 46),
  Subject('تفکر و سبک زندگی', '✧', Color(0xFFFFF2E9), 50),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      _dashboard(),
      const QuizPage(),
      const AiPage(),
      const ProfilePage(),
    ];
    return Scaffold(
      body: SafeArea(child: pages[tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE9EDFF),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'خانه'),
          NavigationDestination(icon: Icon(Icons.assignment_rounded), label: 'آزمون'),
          NavigationDestination(icon: Icon(Icons.auto_awesome), label: 'هوش مصنوعی'),
          NavigationDestination(icon: Icon(Icons.person_rounded), label: 'حساب من'),
        ],
      ),
    );
  }

  Widget _dashboard() {
    return LayoutBuilder(builder: (context, constraints) {
      final wide = constraints.maxWidth > 700;
      return SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: wide ? 32 : 20, vertical: 18),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1050),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Container(
                  width: 46, height: 46,
                  decoration: BoxDecoration(color: blue, borderRadius: BorderRadius.circular(15)),
                  child: const Icon(Icons.school_rounded, color: Colors.white, size: 27),
                ),
                const SizedBox(width: 12),
                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('هفتم‌یار', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900, color: ink)),
                  Text('همراه هوشمند یادگیری', style: TextStyle(color: muted, fontSize: 12)),
                ])),
                IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded, color: ink)),
              ]),
              const SizedBox(height: 25),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF4361EE), Color(0xFF6C7FF2)]),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('سلام! آماده‌ای بهتر یاد بگیری؟', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('امروز با یک آزمون کوتاه شروع کن و پیشرفتت را ببین.', style: TextStyle(color: Colors.white70, height: 1.7)),
                  const SizedBox(height: 17),
                  FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: blue),
                    onPressed: () => setState(() => tab = 1),
                    child: const Text('شروع آزمون'),
                  ),
                ]),
              ),
              const SizedBox(height: 22),
              Row(children: [
                Expanded(child: _stat('آزمون‌های انجام‌شده', '۱۲', Icons.assignment_turned_in_outlined, const Color(0xFFEAF0FF))),
                const SizedBox(width: 12),
                Expanded(child: _stat('میانگین امتیاز', '۱۸٫۵', Icons.trending_up_rounded, const Color(0xFFE8F7F1))),
              ]),
              const SizedBox(height: 27),
              _sectionTitle('درس‌های پایه هفتم', 'همه درس‌ها'),
              const SizedBox(height: 13),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: subjects.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: wide ? 4 : 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: wide ? 2.5 : 1.85,
                ),
                itemBuilder: (context, i) => _subjectCard(subjects[i]),
              ),
              const SizedBox(height: 24),
              _sectionTitle('پیشنهاد امروز', ''),
              const SizedBox(height: 12),
              Card(child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                leading: Container(width: 46, height: 46, decoration: BoxDecoration(color: const Color(0xFFFFF1E8), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.lightbulb_outline, color: Color(0xFFE58A45))),
                title: const Text('مرور هوشمند ریاضی', style: TextStyle(fontWeight: FontWeight.bold, color: ink)),
                subtitle: const Text('برای تثبیت مطالبی که قبلاً یاد گرفته‌ای'),
                trailing: const Icon(Icons.chevron_left_rounded),
                onTap: () => setState(() => tab = 1),
              )),
              const SizedBox(height: 16),
            ]),
          ),
        ),
      );
    });
  }

  Widget _stat(String label, String value, IconData icon, Color bg) => Expanded(
    child: Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(19)), child: Row(children: [
      Container(width: 40, height: 40, decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(13)), child: Icon(icon, color: blue)),
      const SizedBox(width: 10),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 19, color: ink)),
        Text(label, style: const TextStyle(fontSize: 10, color: muted), maxLines: 2),
      ])),
    ])),
  );

  Widget _sectionTitle(String title, String action) => Row(children: [
    Expanded(child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: ink))),
    if (action.isNotEmpty) Text(action, style: const TextStyle(color: blue, fontSize: 12, fontWeight: FontWeight.bold)),
  ]);

  Widget _subjectCard(Subject s) => InkWell(
    borderRadius: BorderRadius.circular(18),
    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SubjectPage(subject: s))),
    child: Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Row(children: [
          Container(width: 34, height: 34, decoration: BoxDecoration(color: s.color, borderRadius: BorderRadius.circular(11)), child: Center(child: Text(s.icon, style: const TextStyle(fontWeight: FontWeight.bold, color: ink, fontSize: 17)))),
          const Spacer(),
          const Icon(Icons.more_horiz, color: muted, size: 18),
        ]),
        Text(s.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, color: ink, fontSize: 13)),
        ClipRRect(borderRadius: BorderRadius.circular(10), child: LinearProgressIndicator(value: s.progress / 100, minHeight: 5, backgroundColor: pale, color: blue)),
        Text('${s.progress}٪ پیشرفت', style: const TextStyle(fontSize: 10, color: muted)),
      ]),
    ),
  );
}

class SubjectPage extends StatelessWidget {
  final Subject subject;
  const SubjectPage({super.key, required this.subject});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(subject.name)),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      Text('مباحث ${subject.name}', style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: ink)),
      const SizedBox(height: 8),
      const Text('در نسخه‌های بعدی، فصل‌ها و صفحات کتاب در این بخش نمایش داده می‌شوند.', style: TextStyle(color: muted, height: 1.8)),
      const SizedBox(height: 18),
      for (int i = 1; i <= 8; i++) Card(child: ListTile(
        leading: CircleAvatar(backgroundColor: subject.color, child: Text('$i', style: const TextStyle(color: ink))),
        title: Text('فصل $i'),
        subtitle: const Text('هنوز محتوایی اضافه نشده است'),
        trailing: const Icon(Icons.chevron_left),
      )),
    ]),
  );
}

class QuizPage extends StatelessWidget {
  const QuizPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('آزمون‌ساز')),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      const Text('آزمون دلخواهت را بساز', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: ink)),
      const SizedBox(height: 8),
      const Text('درس، محدوده مطالعه و سطح دشواری را انتخاب کن.', style: TextStyle(color: muted)),
      const SizedBox(height: 22),
      _choiceCard(Icons.menu_book_rounded, 'انتخاب درس', 'مثلاً ریاضی یا علوم'),
      _choiceCard(Icons.filter_3_rounded, 'محدوده آزمون', 'فصل، چند فصل یا صفحات دلخواه'),
      _choiceCard(Icons.tune_rounded, 'سطح دشواری', 'آسان، متوسط، سخت و فراتر از کتاب'),
      _choiceCard(Icons.format_list_numbered_rounded, 'تعداد سؤال', '۱۰، ۱۵، ۲۰ یا تعداد دلخواه'),
      const SizedBox(height: 18),
      FilledButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('آزمون‌ساز در مرحله بعد به بانک سؤال متصل می‌شود.'))), icon: const Icon(Icons.auto_awesome), label: const Text('ساخت آزمون')),
      const SizedBox(height: 12),
      const Text('توجه: این نسخه نمایشی است و هنوز بانک سؤال و هوش مصنوعی به آن متصل نشده‌اند.', style: TextStyle(color: muted, fontSize: 12)),
    ]),
  );

  Widget _choiceCard(IconData icon, String title, String subtitle) => Card(
    child: ListTile(contentPadding: const EdgeInsets.all(14), leading: Icon(icon, color: blue, size: 26), title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(subtitle), trailing: const Icon(Icons.chevron_left)),
  );
}

class AiPage extends StatelessWidget {
  const AiPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('معلم هوشمند')),
    body: Center(child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(width: 88, height: 88, decoration: BoxDecoration(color: const Color(0xFFE9EDFF), borderRadius: BorderRadius.circular(28)), child: const Icon(Icons.auto_awesome, color: blue, size: 42)),
        const SizedBox(height: 20),
        const Text('معلم خصوصی تو', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: ink)),
        const SizedBox(height: 8),
        const Text('از ریاضی تا علوم؛ سؤال بپرس، عکس تمرینت را بفرست و پاسخ را مرحله‌به‌مرحله یاد بگیر.', textAlign: TextAlign.center, style: TextStyle(color: muted, height: 1.8)),
        const SizedBox(height: 20),
        const Text('اتصال هوش مصنوعی در مرحله سرور اضافه خواهد شد.', style: TextStyle(fontSize: 12, color: muted)),
      ]),
    )),
  );
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('حساب من')),
    body: ListView(padding: const EdgeInsets.all(20), children: const [
      CircleAvatar(radius: 38, backgroundColor: Color(0xFFE9EDFF), child: Icon(Icons.person, color: blue, size: 40)),
      SizedBox(height: 14),
      Center(child: Text('دانش‌آموز پایه هفتم', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: ink))),
      SizedBox(height: 24),
      Card(child: ListTile(leading: Icon(Icons.bar_chart, color: blue), title: Text('گزارش پیشرفت'), trailing: Icon(Icons.chevron_left))),
      Card(child: ListTile(leading: Icon(Icons.bookmark_outline, color: blue), title: Text('سؤال‌های ذخیره‌شده'), trailing: Icon(Icons.chevron_left))),
      Card(child: ListTile(leading: Icon(Icons.settings_outlined, color: blue), title: Text('تنظیمات'), trailing: Icon(Icons.chevron_left))),
    ]),
  );
}
