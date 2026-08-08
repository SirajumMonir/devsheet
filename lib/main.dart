import 'package:flutter/material.dart';

void main() {
  // ১. ফ্রেমওয়ার্ক ইনিশিয়ালাইজেশন (Framework Initialization)
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DevSheetApp());
}

// ২. মূল অ্যাপ কাঠামো (Core App Structure)
class DevSheetApp extends StatelessWidget {
  const DevSheetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ৭. অ্যাপ কনফিগারেশন - ডিব্যাগ ব্যানার নিয়ন্ত্রণ
      debugShowCheckedModeBanner: false,
      title: 'DevSheet Hub',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF1E293B)),
      ),
      home: const MainTabController(),
    );
  }
}

class MainTabController extends StatefulWidget {
  const MainTabController({super.key});

  @override
  State<MainTabController> createState() => _MainTabControllerState();
}

class _MainTabControllerState extends State<MainTabController> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    DevSheetGridViewScreen(),
    ChapterQuizScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.cyanAccent,
        unselectedItemColor: Colors.white54,
        backgroundColor: const Color(0xFF1E293B),
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: 'Git Chapters Grid',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.quiz),
            label: 'Chapter Quiz',
          ),
        ],
      ),
    );
  }
}

// ২. মূল অ্যাপ কাঠামো - Scaffold ইমপ্লিমেন্টেশন
class DevSheetGridViewScreen extends StatelessWidget {
  const DevSheetGridViewScreen({super.key});

  // ৫. মিডিয়া ও কন্টেন্ট হ্যান্ডলিং - ডাইনামিক ডাটা লিস্ট (List of Maps)
  final List<Map<String, String>> gitModules = const [
    {
      'title': 'Ch 1: Why Git Exists',
      'cmd': 'git status',
      'imageUrl':
          'https://images.unsplash.com/photo-1618401471353-b98afee0b2eb?w=500&q=80',
    },
    {
      'title': 'Ch 2: Setup Identity',
      'cmd': 'git config --global user.name',
      'imageUrl':
          'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=500&q=80',
    },
    {
      'title': 'Ch 3: First Repository',
      'cmd': 'git init',
      'imageUrl':
          'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=500&q=80',
    },
    {
      'title': 'Ch 4: Staging Area',
      'cmd': 'git add .',
      'imageUrl':
          'https://images.unsplash.com/photo-1542831371-29b0f74f9713?w=500&q=80',
    },
    {
      'title': 'Ch 5: Commits & Logs',
      'cmd': 'git commit -m "msg"',
      'imageUrl':
          'https://images.unsplash.com/photo-1516116211223-425826831d10?w=500&q=80',
    },
    {
      'title': 'Ch 8: Safe Undoing',
      'cmd': 'git restore --staged',
      'imageUrl':
          'https://images.unsplash.com/photo-1504639725590-34d0984388bd?w=500&q=80',
    },
    {
      'title': 'Ch 9: Merge Conflicts',
      'cmd': 'git switch -c feature',
      'imageUrl':
          'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=500&q=80',
    },
    {
      'title': 'Ch 10: Remote GitHub',
      'cmd': 'git push -u origin main',
      'imageUrl':
          'https://images.unsplash.com/photo-1618401471353-b98afee0b2eb?w=500&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DevSheet: Git Chapters Grid'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child:
            // ৪. ডাটা ডিসপ্লে এবং গ্রিড লেআউট - GridView.builder
            GridView.builder(
              itemCount: gitModules.length,
              // ৪. লেআউট কন্ট্রোল - SliverGridDelegateWithFixedCrossAxisCount
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (context, index) {
                final module = gitModules[index];
                return
                // ৬. ইউজার ইন্টারঅ্যাকশন - GestureDetector
                GestureDetector(
                  onTap: () {
                    // ৩. ইন্টারঅ্যাক্টিভ ফিডব্যাক - কাস্টম SnackBar
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Selected: ${module['title']}\nCommand: ${module['cmd']}',
                        ),
                        backgroundColor: Colors.cyan,
                        duration: const Duration(seconds: 2),
                        action: SnackBarAction(
                          label: 'OK',
                          textColor: Colors.black,
                          onPressed: () {},
                        ),
                      ),
                    );
                  },
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          // ৫. মিডিয়া ও কন্টেন্ট হ্যান্ডলিং - Image.network (Fix: removed invalid const)
                          child: Image.network(
                            module['imageUrl']!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                                  color: Colors.grey,
                                  child: const Icon(
                                    Icons.broken_image,
                                    size: 50,
                                  ),
                                ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                module['title']!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: Colors.cyanAccent,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                module['cmd']!,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.greenAccent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      ),
    );
  }
}

// অধ্যায়ভিত্তিক কুইজ সেকশন
class ChapterQuizScreen extends StatefulWidget {
  const ChapterQuizScreen({super.key});

  @override
  State<ChapterQuizScreen> createState() => _ChapterQuizScreenState();
}

class _ChapterQuizScreenState extends State<ChapterQuizScreen> {
  int _questionIndex = 0;
  int _score = 0;

  final List<Map<String, dynamic>> _questions = const [
    {
      'chapter': 'Chapter 1: Why Git Exists',
      'q': 'What primary problem does Git solve?',
      'options': [
        'Speeds up PC',
        'Tracks structured file version history',
        'Formats code',
        'Deletes files',
      ],
      'ans': 1,
    },
    {
      'chapter': 'Chapter 3: First Repository',
      'q': 'Which command creates the hidden .git directory?',
      'options': ['git start', 'git create', 'git init', 'git add'],
      'ans': 2,
    },
    {
      'chapter': 'Chapter 8: Undoing Mistakes',
      'q': 'Which command safely unstages a file without deleting changes?',
      'options': [
        'git delete',
        'git restore --staged',
        'git reset --hard',
        'git clear',
      ],
      'ans': 1,
    },
  ];

  void _answerQuestion(int selectedIndex) {
    if (selectedIndex == _questions[_questionIndex]['ans']) {
      _score++;
    }
    setState(() {
      _questionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Git Chapter Assessment Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _questionIndex < _questions.length
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _questions[_questionIndex]['chapter'] as String,
                    style: const TextStyle(
                      color: Colors.cyanAccent,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _questions[_questionIndex]['q'] as String,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ...(_questions[_questionIndex]['options'] as List<String>)
                      .asMap()
                      .entries
                      .map((entry) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1E293B),
                              // Fix: Used correct EdgeInsets.symmetric
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            onPressed: () => _answerQuestion(entry.key),
                            child: Text(
                              entry.value,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        );
                      }),
                ],
              )
            : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.stars, size: 80, color: Colors.amber),
                    const SizedBox(height: 10),
                    Text(
                      'Quiz Completed!\nYour Score: $_score / ${_questions.length}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () => setState(() {
                        _score = 0;
                        _questionIndex = 0;
                      }),
                      child: const Text('Restart Quiz'),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
