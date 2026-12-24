import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final skills = [
      ('الیکٹریشن', 'گھریلو و کمرشل وائرنگ', Icons.electrical_services),
      ('پلمبر', 'پائپ لائن و فٹنگ', Icons.plumbing),
      ('درزی / سلائی', 'مردانہ و زنانہ لباس', Icons.checkroom),
      ('موبائل مرمت', 'ہارڈویئر و سافٹ ویئر', Icons.smartphone),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('ہنر مند پاکستان'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'ایڈمن لاگ ان',
            icon: const Icon(Icons.admin_panel_settings),
            onPressed: () => Navigator.pushNamed(context, '/admin-login'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Color(0xFF0F5132), Color(0xFF198754)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'پاکستان کے ہنر مندوں کا پلیٹ فارم',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'قریب ترین کاریگر تلاش کریں یا اپنا ہنر رجسٹر کروائیں۔',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF0F5132),
                  ),
                  onPressed: () => Navigator.pushNamed(context, '/admin-login'),
                  icon: const Icon(Icons.login),
                  label: const Text('ایڈمن پینل کھولیں'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'مقبول شعبے',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...skills.map(
            (item) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: CircleAvatar(child: Icon(item.$3)),
                title: Text(item.$1),
                subtitle: Text(item.$2),
                trailing: const Icon(Icons.arrow_back_ios_new, size: 16),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${item.$1} کی فہرست جلد شامل ہوگی')),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
