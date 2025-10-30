import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/theme_notifier.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Widget _buildInfoCard(BuildContext context,{
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).primaryColor),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context, listen: false);
    final isDarkMode =
        Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hồ Sơ Cá Nhân'),
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: themeNotifier.toggleTheme,
          ),
        ],
      ),
      body: ListView(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: <Widget>[
                const CircleAvatar(
                  radius: 70,
                  backgroundImage: NetworkImage('https://picsum.photos/200'),
                  backgroundColor: Colors.blue,
                ),
                const SizedBox(height: 16),
                Text(
                  'Nguyễn Văn A',
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Lập trình viên Flutter | Developer',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Chào, tôi là A, một lập trình viên Flutter đam mê xây dựng các ứng dụng di động đẹp và đáp ứng. Tôi thích học hỏi công nghệ mới.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, bottom: 8.0),
                  child: Text(
                    'KỸ NĂNG',
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
                _buildInfoCard(context,
                  icon: Icons.code,
                  title: 'Flutter & Dart',
                  subtitle: 'Phát triển ứng dụng đa nền tảng',
                  onTap: () => print('Kỹ năng Flutter'),
                ),
                _buildInfoCard(context,
                  icon: Icons.storage,
                  title: 'REST APIs & Database',
                  subtitle: 'Tích hợp dịch vụ backend',
                  onTap: () => print('Kỹ năng Backend'),
                ),
              ],
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, bottom: 8.0),
                  child: Text(
                    'LIÊN KẾT',
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
                _buildInfoCard(context,
                  icon: Icons.link,
                  title: 'GitHub',
                  subtitle: 'Xem các dự án của tôi',
                  onTap: () => print('Truy cập GitHub'),
                ),
                _buildInfoCard(context,
                  icon: Icons.email,
                  title: 'Email',
                  subtitle: 'a.nguyen@email.com',
                  onTap: () => print('Gửi email'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}