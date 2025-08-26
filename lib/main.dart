import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'dart:async';

void main() {
  runApp(const VizitApp());
}

class VizitApp extends StatelessWidget {
  const VizitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vizit Dar Manzel',
      debugShowCheckedModeBanner: false,
      locale: const Locale('fa', 'IR'),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('fa', 'IR')],
      builder: (context, child) => Directionality(textDirection: TextDirection.rtl, child: child!),
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5FAFF),
        fontFamily: 'Vazirmatn',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vizit Dar Manzel'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFF1E88E5), Color(0xFF10B981)]),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              title: const Text('درخواست سریع ویزیت در منزل'),
              subtitle: const Text('انتخاب خدمت، زمان و مکان'),
              trailing: ElevatedButton(
                onPressed: () {},
                child: const Text('رزرو'),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              title: const Text('ورود / ثبت‌نام'),
              subtitle: const Text('ورود با شماره موبایل (OTP)'),
              trailing: ElevatedButton(
                onPressed: () {},
                child: const Text('ورود'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}