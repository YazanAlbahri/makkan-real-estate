import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/home_screen_widgets/buttom_navbar.dart';

// استيراد الشاشات الأخرى
import 'bottomnav_screens/new_property.dart';
import 'bottomnav_screens/home_screen.dart';
import 'bottomnav_screens/messages_screen.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  MainScreenState createState() => MainScreenState();
}

class MainScreenState extends ConsumerState<MainScreen> {
  int _selectedIndex = 0; // ✅ تحديد الفهرس الأولي للشاشة الافتراضية

  // ✅ قائمة الشاشات التي يمكن التنقل بينها
  final List<Widget> _screens = [
    const HomeScreen(),     // الشاشة الرئيسية
    const MessageScreen(userId: '', conversationId: 0, receiverName: '',), // شاشة الرسائل
    const PropertySubmissionScreen(),  // شاشة الملف الشخصي
  ];

  // ✅ عند الضغط على أيقونة في النافبار
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index; // تحديث الفهرس لعرض الشاشة الجديدة
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffdfdfe),
      body: IndexedStack(
        index: _selectedIndex, // ✅ عرض الشاشة النشطة فقط
        children: _screens,    // ✅ عرض الشاشات الأخرى عند تغيير الفهرس
      ),
      bottomNavigationBar: BottomNavBar(
        onItemTapped: _onItemTapped,
        selectedIndex: _selectedIndex,
      ),
    );
  }
}
