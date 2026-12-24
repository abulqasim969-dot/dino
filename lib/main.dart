import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/admin_login_screen.dart';
import 'screens/admin_screen.dart';

class Worker {
  final String name;
  final String skill;
  final String city;
  final String phone;
  final String experience;
  final double rating;
  final bool online;

  Worker({
    required this.name,
    required this.skill,
    required this.city,
    required this.phone,
    required this.experience,
    this.rating = 4.8,
    this.online = true,
  });
}

class SkillCategory {
  final String name;
  final String subtitle;
  final String group;
  final IconData icon;

  SkillCategory({
    required this.name,
    required this.subtitle,
    required this.group,
    required this.icon,
  });
}

class ChatMessageItem {
  final String sender;
  final String text;
  final String time;
  final bool isMe;

  ChatMessageItem({
    required this.sender,
    required this.text,
    required this.time,
    required this.isMe,
  });
}

class AppData extends ChangeNotifier {
  static final AppData instance = AppData._();
  AppData._();

  static const Color navy = Color(0xFF0A254F);
  static const Color yellow = Color(0xFFFFB800);
  static const Color bg = Color(0xFFF3F6FB);

  final List<SkillCategory> categories = [
    SkillCategory(name: 'Mason & Builder', subtitle: 'Construction & Repair Work', group: 'Construction', icon: Icons.foundation),
    SkillCategory(name: 'Electrician', subtitle: 'Electrical Work & Fitting', group: 'Repairs', icon: Icons.electrical_services),
    SkillCategory(name: 'Plumber', subtitle: 'Water & Sanitary Services', group: 'Home Services', icon: Icons.plumbing),
    SkillCategory(name: 'Labour', subtitle: 'Daily & Site Helpers', group: 'Construction', icon: Icons.engineering),
    SkillCategory(name: 'Carpenter & Furniture', subtitle: 'Wood Work & Furniture', group: 'Home Services', icon: Icons.handyman),
    SkillCategory(name: 'Painter', subtitle: 'Painting Services', group: 'Home Services', icon: Icons.format_paint),
    SkillCategory(name: 'Tiles & Marble', subtitle: 'Tiles Fitting & Marble Work', group: 'Construction', icon: Icons.grid_view),
    SkillCategory(name: 'AC Technician', subtitle: 'AC Service, Repair & Gas', group: 'Repairs', icon: Icons.ac_unit),
    SkillCategory(name: 'Tailor / Stitching', subtitle: 'Men & Women Stitching', group: 'Home Services', icon: Icons.checkroom),
    SkillCategory(name: 'Mobile Repair', subtitle: 'Hardware & Software Fix', group: 'Repairs', icon: Icons.smartphone),
    SkillCategory(name: 'Auto Mechanic', subtitle: 'Car & Bike Maintenance', group: 'Repairs', icon: Icons.car_repair),
    SkillCategory(name: 'Welder', subtitle: 'Iron & Steel Fabrication', group: 'Construction', icon: Icons.build),
  ];

  final List<Worker> workers = [
    Worker(name: 'Ali Raza', skill: 'Electrician', city: 'Gujranwala', phone: '0300-1234567', experience: '6 yrs', rating: 4.8, online: true),
    Worker(name: 'Bilal Ahmed', skill: 'Mason & Builder', city: 'Lahore', phone: '0301-5544332', experience: '8 yrs', rating: 4.9, online: true),
    Worker(name: 'Usman Tariq', skill: 'Plumber', city: 'Rawalpindi', phone: '0333-9988776', experience: '5 yrs', rating: 4.7, online: false),
    Worker(name: 'Kamran Sheikh', skill: 'Tailor / Stitching', city: 'Faisalabad', phone: '0321-4455667', experience: '7 yrs', rating: 4.8, online: true),
  ];

  final List<String> jobs = [
    'Need Electrician for house wiring in Gujranwala',
    'Looking for Mason for boundary wall repair',
  ];

  final List<ChatMessageItem> messages = [
    ChatMessageItem(sender: 'Ali Raza', text: 'Assalam-o-Alaikum, I am available for wiring work.', time: '09:40 AM', isMe: false),
    ChatMessageItem(sender: 'You', text: 'Can you visit tomorrow morning?', time: '09:42 AM', isMe: true),
  ];

  void addCategory(String name, String subtitle, String group) {
    categories.insert(
      0,
      SkillCategory(name: name, subtitle: subtitle, group: group, icon: Icons.work_outline),
    );
    notifyListeners();
  }

  void addWorker(Worker w) {
    workers.insert(0, w);
    notifyListeners();
  }

  void addJob(String job) {
    jobs.insert(0, job);
    notifyListeners();
  }

  void sendMessage(String text) {
    messages.add(
      ChatMessageItem(sender: 'You', text: text, time: 'Now', isMe: true),
    );
    notifyListeners();
  }

  List<Worker> workersBySkill(String skill) {
    return workers.where((w) => w.skill == skill).toList();
  }
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const HunarMandApp());
}

class HunarMandApp extends StatelessWidget {
  const HunarMandApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ہنر مند پاکستان',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppData.navy,
          primary: AppData.navy,
          secondary: AppData.yellow,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: AppData.bg,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppData.navy,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/admin-login': (context) => const AdminLoginScreen(),
        '/admin': (context) => const AdminScreen(),
      },
    );
  }
}
