import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// ================= APP =================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

/// ================= HOME SCREEN =================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Color selectedColor = Colors.grey;

  Future<void> _pickColor() async {
    // 🔥 Mở màn hình và chờ dữ liệu trả về
    final result = await Navigator.push<Color>(
      context,
      MaterialPageRoute(builder: (_) => const PickColorScreen()),
    );

    // 🔥 Nếu có chọn màu thì update
    if (result != null) {
      setState(() {
        selectedColor = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🔥 Box hiển thị màu
            Container(width: 150, height: 150, color: selectedColor),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _pickColor,
              child: const Text('Pick Color'),
            ),
          ],
        ),
      ),
    );
  }
}

/// ================= PICK COLOR SCREEN =================
class PickColorScreen extends StatelessWidget {
  const PickColorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pick Color')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildColorButton(context, 'Red', Colors.red),
            _buildColorButton(context, 'Blue', Colors.blue),
            _buildColorButton(context, 'Green', Colors.green),
          ],
        ),
      ),
    );
  }

  Widget _buildColorButton(BuildContext context, String label, Color color) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: color),
        onPressed: () {
          // 🔥 Trả dữ liệu về màn trước
          Navigator.pop(context, color);
        },
        child: Text(label),
      ),
    );
  }
}
