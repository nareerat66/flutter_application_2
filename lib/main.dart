import 'package:flutter/material.dart';
 
void main() {
  runApp(const MyApp());
}
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}
 
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
 
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
 
class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    final List<String> entries = List<String>.generate(
      50,
      (i) => 'Item ${i + 1}',
    );
 
    return Scaffold(
      appBar: AppBar(
        title: const Text('ปฏิบัติการบทที่ 5 - Layouts'),
        backgroundColor: const Color.fromARGB(255, 111, 220, 239),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: entries.length, // จำนวนรายการทั้งหมด
          itemBuilder: (BuildContext context, int index) {
            // ฟังก์ชันนี้ถูกเรียกสำหรับแต่ละรายการที่มองเห็น
            // 'index' คือตำแหน่งของรายการปัจจุบัน (0, 1, 2, ...)
            return Container(
              height: 50,
              color: Colors.cyan[100 + (index % 8) * 100], // เปลี่ยนสีตาม index
              child: Center(child: Text(entries[index])),
            );
          },
        ),
      ),
    );
  }
}
 
 