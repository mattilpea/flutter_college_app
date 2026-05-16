import 'package:flutter/material.dart';

void main() {
  runApp(const MyBristolCollegeApp());
}

// Main app widget: holds the dark mode state and app-wide Material themes.
class MyBristolCollegeApp extends StatefulWidget {
  const MyBristolCollegeApp({super.key});

  @override
  State<MyBristolCollegeApp> createState() => _MyBristolCollegeAppState();
}

class _MyBristolCollegeAppState extends State<MyBristolCollegeApp> {
  bool _isDarkMode = false;

  void _setDarkMode(bool value) {
    setState(() {
      _isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Bristol College App',
      debugShowCheckedModeBanner: false,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      home: LoginScreen(
        isDarkMode: _isDarkMode,
        onDarkModeChanged: _setDarkMode,
      ),
    );
  }
}

// City of Bristol College inspired Material theme using blue, white and purple.
ThemeData _buildTheme(Brightness brightness) {
  const collegeBlue = Color(0xFF0057B8);
  const collegePurple = Color(0xFF6D2EA0);
  final isDark = brightness == Brightness.dark;

  return ThemeData(
    brightness: brightness,
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: collegeBlue,
      brightness: brightness,
      primary: collegeBlue,
      secondary: collegePurple,
      surface: isDark ? const Color(0xFF121826) : Colors.white,
    ),
    scaffoldBackgroundColor: isDark
        ? const Color(0xFF0D111B)
        : const Color(0xFFF4F7FB),
    appBarTheme: const AppBarTheme(centerTitle: false),
    cardTheme: CardThemeData(
      elevation: 1,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    ),
  );
}

// Shared sample data models for timetable, grades and assignments.
class Lesson {
  const Lesson({
    required this.name,
    required this.teacher,
    required this.room,
    required this.startTime,
    required this.endTime,
    required this.day,
  });

  final String name;
  final String teacher;
  final String room;
  final String startTime;
  final String endTime;
  final String day;
}

class GradeInfo {
  const GradeInfo({
    required this.subject,
    required this.grade,
    required this.progress,
    required this.feedback,
    required this.color,
  });

  final String subject;
  final String grade;
  final double progress;
  final String feedback;
  final Color color;
}

class Assignment {
  const Assignment({
    required this.title,
    required this.subject,
    required this.dueDate,
    required this.status,
    required this.color,
  });

  final String title;
  final String subject;
  final String dueDate;
  final String status;
  final Color color;
}

const lessons = [
  Lesson(
    name: 'Mobile App Development',
    teacher: 'Ms Patel',
    room: 'B2.14',
    startTime: '09:00',
    endTime: '10:30',
    day: 'Monday',
  ),
  Lesson(
    name: 'Website Development',
    teacher: 'Mr Hughes',
    room: 'C1.03',
    startTime: '11:00',
    endTime: '12:30',
    day: 'Tuesday',
  ),
  Lesson(
    name: 'Computer Systems',
    teacher: 'Dr Khan',
    room: 'IT Lab 4',
    startTime: '13:15',
    endTime: '14:45',
    day: 'Wednesday',
  ),
  Lesson(
    name: 'Digital Graphics',
    teacher: 'Ms Green',
    room: 'Design Studio',
    startTime: '10:45',
    endTime: '12:15',
    day: 'Thursday',
  ),
  Lesson(
    name: 'Project Workshop',
    teacher: 'Mr Carter',
    room: 'B1.08',
    startTime: '09:30',
    endTime: '11:30',
    day: 'Friday',
  ),
];

const grades = [
  GradeInfo(
    subject: 'Unit 17 Mobile App Development',
    grade: 'Distinction',
    progress: 0.88,
    feedback:
        'Strong prototype work. Improve testing notes for the final hand-in.',
    color: Color(0xFF0057B8),
  ),
  GradeInfo(
    subject: 'Unit 6 Website Development',
    grade: 'Merit',
    progress: 0.74,
    feedback:
        'Good layout skills. Add more evaluation of accessibility choices.',
    color: Color(0xFF6D2EA0),
  ),
  GradeInfo(
    subject: 'Unit 2 Computer Systems',
    grade: 'Pass',
    progress: 0.62,
    feedback: 'Clear diagrams. Revise hardware terminology before assessment.',
    color: Color(0xFF008C95),
  ),
];

const assignments = [
  Assignment(
    title: 'Flutter Prototype Screens',
    subject: 'Mobile App Development',
    dueDate: '16 May 2026',
    status: 'Upcoming',
    color: Color(0xFF0057B8),
  ),
  Assignment(
    title: 'Accessibility Review',
    subject: 'Website Development',
    dueDate: '18 May 2026',
    status: 'Upcoming',
    color: Color(0xFF6D2EA0),
  ),
  Assignment(
    title: 'Hardware Comparison Report',
    subject: 'Computer Systems',
    dueDate: '12 May 2026',
    status: 'Overdue',
    color: Color(0xFFD33F49),
  ),
  Assignment(
    title: 'User Interface Mood Board',
    subject: 'Digital Graphics',
    dueDate: '08 May 2026',
    status: 'Completed',
    color: Color(0xFF178A45),
  ),
];

// Login screen with validation and navigation into the student area.
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.isDarkMode,
    required this.onDarkModeChanged,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onDarkModeChanged;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _errorMessage;

  void _login() {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter both your email and password.';
      });
      return;
    }

    if (!email.contains('@')) {
      setState(() {
        _errorMessage = 'Please enter a valid email address with an @ symbol.';
      });
      return;
    }

    _errorMessage = null;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => StudentShell(
          isDarkMode: widget.isDarkMode,
          onDarkModeChanged: widget.onDarkModeChanged,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 92,
                    height: 92,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [colorScheme.primary, colorScheme.secondary],
                      ),
                    ),
                    child: const Icon(
                      Icons.school_rounded,
                      size: 48,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'My Bristol College App',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Student prototype login',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 32),
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      prefixIcon: Icon(Icons.lock_outline),
                    ),
                  ),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _errorMessage!,
                      style: TextStyle(
                        color: colorScheme.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: _login,
                    icon: const Icon(Icons.login_rounded),
                    label: const Text('Login'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Main logged-in shell: provides bottom navigation between app sections.
class StudentShell extends StatefulWidget {
  const StudentShell({
    super.key,
    required this.isDarkMode,
    required this.onDarkModeChanged,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onDarkModeChanged;

  @override
  State<StudentShell> createState() => _StudentShellState();
}

class _StudentShellState extends State<StudentShell> {
  int _selectedIndex = 0;

  void _selectScreen(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _logout() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => LoginScreen(
          isDarkMode: widget.isDarkMode,
          onDarkModeChanged: widget.onDarkModeChanged,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(onOpenScreen: _selectScreen),
      const TimetableScreen(),
      const AttendanceGradesScreen(),
      const AssignmentsScreen(),
      SettingsScreen(
        isDarkMode: widget.isDarkMode,
        onDarkModeChanged: widget.onDarkModeChanged,
        onLogout: _logout,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Bristol College App'),
        actions: [
          IconButton(
            tooltip: 'Email',
            onPressed: () => _selectScreen(0),
            icon: const Icon(Icons.mail_outline),
          ),
        ],
      ),
      body: screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectScreen,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Timetable',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Grades',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment),
            label: 'Tasks',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

// Home screen with quick links to the major student app areas.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenScreen});

  final ValueChanged<int> onOpenScreen;

  @override
  Widget build(BuildContext context) {
    final cards = [
      _HomeLink('Timetable', Icons.calendar_month_rounded, 1),
      _HomeLink('Attendance & Grades', Icons.workspace_premium_rounded, 2),
      _HomeLink('Assignments', Icons.assignment_turned_in_rounded, 3),
      _HomeLink('Email', Icons.mark_email_unread_rounded, 0),
      _HomeLink('Settings', Icons.settings_rounded, 4),
    ];

    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome back, Student',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Check your lessons, progress and college tasks for the week.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),
          ResponsiveGrid(
            singleColumnAspectRatio: 3.4,
            multiColumnAspectRatio: 2.2,
            children: cards.map((card) {
              return ActionCard(
                title: card.title,
                icon: card.icon,
                onTap: () => onOpenScreen(card.index),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          SectionCard(
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const CircleAvatar(child: Icon(Icons.campaign_rounded)),
              title: const Text('College update'),
              subtitle: const Text(
                'Unit 17 workshop support is available in the library this Friday.',
              ),
              trailing: Icon(
                Icons.chevron_right,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeLink {
  const _HomeLink(this.title, this.icon, this.index);

  final String title;
  final IconData icon;
  final int index;
}

// Timetable screen with weekly sample lesson data.
class TimetableScreen extends StatelessWidget {
  const TimetableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ScreenTitle(
            title: 'Weekly Timetable',
            subtitle: 'Your sample lessons for this week.',
            icon: Icons.calendar_month_rounded,
          ),
          const SizedBox(height: 16),
          ...lessons.map(
            (lesson) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SectionCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    TimeBadge(day: lesson.day, time: lesson.startTime),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lesson.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text('${lesson.teacher} - ${lesson.room}'),
                          const SizedBox(height: 4),
                          Text('${lesson.startTime} - ${lesson.endTime}'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Attendance and grades screen with progress indicators and feedback.
class AttendanceGradesScreen extends StatelessWidget {
  const AttendanceGradesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ScreenTitle(
            title: 'Attendance & Grades',
            subtitle: 'Track your attendance and predicted progress.',
            icon: Icons.bar_chart_rounded,
          ),
          const SizedBox(height: 16),
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.verified_user_rounded,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Attendance',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    Text(
                      '94%',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                LinearProgressIndicator(
                  value: 0.94,
                  minHeight: 12,
                  borderRadius: BorderRadius.circular(20),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Great attendance. Keep arriving on time for morning sessions.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Predicted grades',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ResponsiveGrid(
            singleColumnAspectRatio: 2.1,
            multiColumnAspectRatio: 1.45,
            itemHeight: 210,
            children: grades.map((grade) => GradeCard(grade: grade)).toList(),
          ),
        ],
      ),
    );
  }
}

// Assignments screen with visually sorted sample due dates and statuses.
class AssignmentsScreen extends StatelessWidget {
  const AssignmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ScreenTitle(
            title: 'Assignments',
            subtitle:
                'Sorted by due date with overdue, upcoming and completed examples.',
            icon: Icons.assignment_rounded,
          ),
          const SizedBox(height: 16),
          ...assignments.map(
            (assignment) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SectionCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 12,
                      height: 82,
                      decoration: BoxDecoration(
                        color: assignment.color,
                        borderRadius: BorderRadius.circular(99),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  assignment.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              StatusChip(
                                label: assignment.status,
                                color: assignment.color,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(assignment.subject),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(
                                Icons.event_rounded,
                                size: 18,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(width: 6),
                              Text('Due ${assignment.dueDate}'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Settings screen with dark mode UI, profile details and logout action.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.onDarkModeChanged,
    required this.onLogout,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onDarkModeChanged;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ScreenTitle(
            title: 'Settings',
            subtitle: 'Manage your prototype profile and display preferences.',
            icon: Icons.settings_rounded,
          ),
          const SizedBox(height: 16),
          SectionCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  child: const Text(
                    'S',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Student User',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text('student@cityofbristol.ac.uk'),
                      Text('Course: Level 3 IT'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              secondary: const Icon(Icons.dark_mode_rounded),
              title: const Text('Dark mode'),
              subtitle: const Text('Toggle the app colour theme'),
              value: isDarkMode,
              onChanged: onDarkModeChanged,
            ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: onLogout,
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Logout'),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
              minimumSize: const Size.fromHeight(52),
            ),
          ),
        ],
      ),
    );
  }
}

// Shared responsive page wrapper for phone and tablet layouts.
class AppPage extends StatelessWidget {
  const AppPage({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isTablet = constraints.maxWidth >= 700;
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 48 : 18,
              vertical: 18,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 980),
                child: child,
              ),
            ),
          );
        },
      ),
    );
  }
}

class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.children,
    this.singleColumnAspectRatio = 3.4,
    this.multiColumnAspectRatio = 2.2,
    this.itemHeight,
  });

  final List<Widget> children;
  final double singleColumnAspectRatio;
  final double multiColumnAspectRatio;
  final double? itemHeight;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 760
            ? 3
            : constraints.maxWidth >= 520
            ? 2
            : 1;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: children.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: itemHeight,
            childAspectRatio: columns == 1
                ? singleColumnAspectRatio
                : multiColumnAspectRatio,
          ),
          itemBuilder: (context, index) => children[index],
        );
      },
    );
  }
}

class ActionCard extends StatelessWidget {
  const ActionCard({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: colorScheme.primaryContainer,
                child: Icon(icon, color: colorScheme.primary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: colorScheme.secondary),
            ],
          ),
        ),
      ),
    );
  }
}

class SectionCard extends StatelessWidget {
  const SectionCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(padding: const EdgeInsets.all(18), child: child),
    );
  }
}

class ScreenTitle extends StatelessWidget {
  const ScreenTitle({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          backgroundColor: colorScheme.secondaryContainer,
          child: Icon(icon, color: colorScheme.secondary),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(subtitle),
            ],
          ),
        ),
      ],
    );
  }
}

class TimeBadge extends StatelessWidget {
  const TimeBadge({super.key, required this.day, required this.time});

  final String day;
  final String time;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: 64,
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            day.substring(0, 3),
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 2),
          Text(
            time,
            style: TextStyle(color: colorScheme.primary, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class GradeCard extends StatelessWidget {
  const GradeCard({super.key, required this.grade});

  final GradeInfo grade;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.school_rounded, color: grade.color),
          const SizedBox(height: 10),
          Text(
            grade.subject,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Predicted: ${grade.grade}',
            style: TextStyle(color: grade.color, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: grade.progress,
            color: grade.color,
            minHeight: 10,
            borderRadius: BorderRadius.circular(20),
          ),
          const SizedBox(height: 8),
          Text(grade.feedback, maxLines: 3, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}
