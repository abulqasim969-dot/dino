import 'package:flutter/material.dart';
import '../main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AppData _data = AppData.instance;
  int _tabIndex = 0;
  String _selectedGroup = 'All';
  String _searchQuery = '';
  final _chatCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _data.addListener(_refresh);
  }

  @override
  void dispose() {
    _data.removeListener(_refresh);
    _chatCtrl.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  void _openSkill(SkillCategory cat) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SkillDetailScreen(category: cat)),
    );
  }

  void _showPostJobSheet() {
    final ctrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 20,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Post a Job / کام کی درخواست', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            TextField(
              controller: ctrl,
              decoration: const InputDecoration(
                labelText: 'آپ کو کون سا کام کروانا ہے؟',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppData.yellow,
                  foregroundColor: AppData.navy,
                ),
                onPressed: () {
                  if (ctrl.text.trim().isNotEmpty) {
                    _data.addJob(ctrl.text.trim());
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Job posted successfully!')),
                    );
                  }
                },
                child: const Text('Submit Job', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCurve({required Widget child, double height = 135}) {
    return Container(
      width: double.infinity,
      height: height,
      decoration: const BoxDecoration(
        color: AppData.navy,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(36),
          bottomRight: Radius.circular(36),
        ),
        border: Border(
          bottom: BorderSide(color: AppData.yellow, width: 4),
        ),
      ),
      child: SafeArea(bottom: false, child: child),
    );
  }

  Widget _buildHomeTab() {
    final featured = _data.categories.take(8).toList();
    final topWorker = _data.workers.first;

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _buildHeaderCurve(
          height: 125,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppData.yellow, width: 2.5),
                  ),
                  child: const Icon(Icons.home_repair_service, color: AppData.navy, size: 30),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text('Hunar', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                          Text('Mand', style: TextStyle(color: AppData.yellow, fontSize: 22, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Text('ہنر مند پاکستان • Skilled People', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
                Stack(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.notifications, color: Colors.white),
                      onPressed: () => setState(() => _tabIndex = 2),
                    ),
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                        child: Text('${_data.messages.length}', style: const TextStyle(color: Colors.white, fontSize: 10)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero Banner
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [AppData.navy, Color(0xFF17458A)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Find Skilled ', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                    const Text('Workers or Get Work Done', style: TextStyle(color: AppData.yellow, fontSize: 19, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppData.yellow,
                        foregroundColor: AppData.navy,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: _showPostJobSheet,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Post a Job / کام دیں', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              // Search Bar
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: (v) => setState(() => _searchQuery = v),
                      decoration: InputDecoration(
                        hintText: 'Search for a service...',
                        prefixIcon: const Icon(Icons.search, color: AppData.navy),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(vertical: 0),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  InkWell(
                    onTap: () => setState(() => _tabIndex = 1),
                    child: Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.tune, color: AppData.navy),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Quick Grid (8 Categories)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: featured.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, i) {
                  final cat = featured[i];
                  return InkWell(
                    onTap: () => _openSkill(cat),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(cat.icon, color: AppData.navy, size: 26),
                          const SizedBox(height: 6),
                          Text(
                            cat.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Nearby Professionals', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppData.navy)),
                  TextButton(
                    onPressed: () => setState(() => _tabIndex = 1),
                    child: const Text('See All →', style: TextStyle(color: AppData.navy, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: AppData.yellow.withOpacity(0.25),
                      child: const Icon(Icons.person, size: 34, color: AppData.navy),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(topWorker.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              const Spacer(),
                              const Icon(Icons.circle, color: Colors.green, size: 9),
                              const SizedBox(width: 4),
                              const Text('Online', style: TextStyle(color: Colors.green, fontSize: 12)),
                            ],
                          ),
                          Text('${topWorker.skill} • ${topWorker.city}', style: const TextStyle(color: Colors.black54)),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.star, color: AppData.yellow, size: 17),
                              Text(' ${topWorker.rating}', style: const TextStyle(fontWeight: FontWeight.bold)),
                              const Spacer(),
                              FilledButton.icon(
                                style: FilledButton.styleFrom(
                                  backgroundColor: AppData.navy,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                ),
                                onPressed: () => _showContactDialog(topWorker),
                                icon: const Icon(Icons.call, size: 16),
                                label: const Text('Contact'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategoriesTab() {
    final groups = ['All', 'Construction', 'Home Services', 'Repairs'];
    final filtered = _data.categories.where((c) {
      final matchesGroup = _selectedGroup == 'All' || c.group == _selectedGroup;
      final matchesQuery = _searchQuery.isEmpty ||
          c.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          c.subtitle.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesGroup && matchesQuery;
    }).toList();

    return Column(
      children: [
        _buildHeaderCurve(
          height: 105,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => setState(() => _tabIndex = 0),
                ),
                const Expanded(
                  child: Text('Categories', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle, color: AppData.yellow),
                  tooltip: 'Admin Add Category',
                  onPressed: () => Navigator.pushNamed(context, '/admin-login'),
                ),
              ],
            ),
          ),
        ),
        SizedBox(
          height: 50,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            scrollDirection: Axis.horizontal,
            itemCount: groups.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final g = groups[i];
              final active = _selectedGroup == g;
              return ChoiceChip(
                label: Text(g),
                selected: active,
                selectedColor: AppData.yellow,
                backgroundColor: Colors.white,
                labelStyle: TextStyle(
                  color: AppData.navy,
                  fontWeight: active ? FontWeight.bold : FontWeight.normal,
                ),
                onSelected: (_) => setState(() => _selectedGroup = g),
              );
            },
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            itemCount: filtered.length + 1,
            itemBuilder: (context, i) {
              if (i == filtered.length) {
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: const LinearGradient(colors: [AppData.navy, Color(0xFF17458A)]),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.emoji_events, color: AppData.yellow, size: 42),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Trusted by Thousands', style: TextStyle(color: AppData.yellow, fontWeight: FontWeight.bold, fontSize: 16)),
                            Text('Safe • Reliable • Professional', style: TextStyle(color: Colors.white70, fontSize: 12)),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppData.yellow,
                          foregroundColor: AppData.navy,
                        ),
                        onPressed: _showPostJobSheet,
                        child: const Text('Get Started →'),
                      ),
                    ],
                  ),
                );
              }
              final cat = filtered[i];
              final count = _data.workersBySkill(cat.name).length;
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: ListTile(
                  leading: Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: AppData.navy.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(cat.icon, color: AppData.navy, size: 28),
                  ),
                  title: Text(cat.name, style: const TextStyle(fontWeight: FontWeight.bold, color: AppData.navy)),
                  subtitle: Text('${cat.subtitle} • Workers: $count'),
                  trailing: const Icon(Icons.chevron_right, color: AppData.navy),
                  onTap: () => _openSkill(cat),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMessagesTab() {
    return Column(
      children: [
        _buildHeaderCurve(
          height: 100,
          child: const Center(
            child: Text('Messages', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(14),
            itemCount: _data.messages.length,
            itemBuilder: (context, i) {
              final m = _data.messages[i];
              return Align(
                alignment: m.isMe ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: m.isMe ? AppData.navy : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m.sender, style: TextStyle(fontSize: 11, color: m.isMe ? AppData.yellow : AppData.navy, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 2),
                      Text(m.text, style: TextStyle(color: m.isMe ? Colors.white : Colors.black87)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _chatCtrl,
                  decoration: InputDecoration(
                    hintText: 'Write a message...',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                style: IconButton.styleFrom(backgroundColor: AppData.yellow, foregroundColor: AppData.navy),
                icon: const Icon(Icons.send),
                onPressed: () {
                  if (_chatCtrl.text.trim().isNotEmpty) {
                    _data.sendMessage(_chatCtrl.text.trim());
                    _chatCtrl.clear();
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProfileTab() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _buildHeaderCurve(
          height: 130,
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(radius: 26, backgroundColor: AppData.yellow, child: Icon(Icons.person, color: AppData.navy, size: 30)),
                SizedBox(height: 6),
                Text('ہنر مند پاکستان', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17)),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.admin_panel_settings, color: AppData.navy),
                  title: const Text('Admin Panel (Protected)'),
                  subtitle: const Text('Add categories & manage workers'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pushNamed(context, '/admin-login'),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.work, color: AppData.navy),
                  title: Text('Posted Jobs (${_data.jobs.length})'),
                  subtitle: Text(_data.jobs.isEmpty ? 'No jobs yet' : _data.jobs.first),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showContactDialog(Worker w) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Hire ${w.name}'),
        content: Text('Category: ${w.skill}\nCity: ${w.city}\nPhone: ${w.phone}'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [_buildHomeTab(), _buildCategoriesTab(), _buildMessagesTab(), _buildProfileTab()];
    return Scaffold(
      body: pages[_tabIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tabIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppData.navy,
        unselectedItemColor: Colors.black54,
        backgroundColor: Colors.white,
        onTap: (i) => setState(() => _tabIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble), label: 'Messages'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class SkillDetailScreen extends StatefulWidget {
  final SkillCategory category;
  const SkillDetailScreen({super.key, required this.category});

  @override
  State<SkillDetailScreen> createState() => _SkillDetailScreenState();
}

class _SkillDetailScreenState extends State<SkillDetailScreen> {
  final AppData _data = AppData.instance;
  final _nameCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _expCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _cityCtrl.dispose();
    _phoneCtrl.dispose();
    _expCtrl.dispose();
    super.dispose();
  }

  void _registerWorker() {
    if (_nameCtrl.text.trim().isEmpty || _cityCtrl.text.trim().isEmpty || _phoneCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Name, City and Phone are required!')),
      );
      return;
    }
    _data.addWorker(
      Worker(
        name: _nameCtrl.text.trim(),
        skill: widget.category.name,
        city: _cityCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        experience: _expCtrl.text.trim().isEmpty ? '2 yrs' : _expCtrl.text.trim(),
      ),
    );
    _nameCtrl.clear();
    _cityCtrl.clear();
    _phoneCtrl.clear();
    _expCtrl.clear();
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Worker registered successfully!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = _data.workersBySkill(widget.category.name);
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.category.name),
          bottom: const TabBar(
            labelColor: AppData.yellow,
            unselectedLabelColor: Colors.white70,
            indicatorColor: AppData.yellow,
            tabs: [
              Tab(icon: Icon(Icons.handshake), text: 'Hire Worker'),
              Tab(icon: Icon(Icons.person_add), text: 'Register / Add Me'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            list.isEmpty
                ? const Center(child: Text('No workers yet in this category.\nSwitch to "Register / Add Me" tab.'))
                : ListView.builder(
                    padding: const EdgeInsets.all(14),
                    itemCount: list.length,
                    itemBuilder: (context, i) {
                      final w = list[i];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: const CircleAvatar(backgroundColor: AppData.navy, child: Icon(Icons.person, color: AppData.yellow)),
                          title: Text(w.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text('${w.city} • Exp: ${w.experience} • ${w.phone}'),
                          trailing: FilledButton(
                            style: FilledButton.styleFrom(backgroundColor: AppData.yellow, foregroundColor: AppData.navy),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (_) => AlertDialog(
                                  title: Text('Hire ${w.name}'),
                                  content: Text('Phone: ${w.phone}\nCity: ${w.city}'),
                                  actions: [
                                    TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
                                  ],
                                ),
                              );
                            },
                            child: const Text('Hire'),
                          ),
                        ),
                      );
                    },
                  ),
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text('Register as ${widget.category.name}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 12),
                        TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Full Name *', border: OutlineInputBorder())),
                        const SizedBox(height: 10),
                        TextField(controller: _cityCtrl, decoration: const InputDecoration(labelText: 'City *', border: OutlineInputBorder())),
                        const SizedBox(height: 10),
                        TextField(controller: _phoneCtrl, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Phone Number *', border: OutlineInputBorder())),
                        const SizedBox(height: 10),
                        TextField(controller: _expCtrl, decoration: const InputDecoration(labelText: 'Experience (e.g. 4 yrs)', border: OutlineInputBorder())),
                        const SizedBox(height: 14),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            style: FilledButton.styleFrom(backgroundColor: AppData.navy, foregroundColor: AppData.yellow),
                            onPressed: _registerWorker,
                            child: const Text('Submit Registration', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
