import 'dart:convert';
import 'package:biblo/theme.dart';
import 'package:flutter/material.dart';
import 'package:biblo/basic_button.dart';
import 'package:biblo/services/api_service.dart';

class AdministratorScreen extends StatefulWidget {
  const AdministratorScreen({super.key});

  @override
  State<AdministratorScreen> createState() => _AdministratorScreenState();
}

class _AdministratorScreenState extends State<AdministratorScreen> {
  bool _isCheckingAccess = true;

  @override
  void initState() {
    super.initState();
    _checkAdminAccess();
  }

  // Ask the server who this user is; the JWT itself doesn't carry is_admin
  Future<void> _checkAdminAccess() async {
    final response = await ApiService.get('/user/me'); // 401 -> ApiService already sends to /login
    if (!mounted) return;

    if (response.statusCode == 200 && jsonDecode(response.body)['is_admin'] == true) {
      setState(() => _isCheckingAccess = false);
    } else if (response.statusCode != 401) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isCheckingAccess) {
      return Scaffold(
        backgroundColor: primaryColor,
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
        backgroundColor: primaryColor,
        body: Center(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Biblo Administrator Screen',
                    style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 30
                    ),
                  ),

                  const BasicButton(route: '/add_book', title: 'ADD'),

                  const BasicButton(route: '/delete_book', title: 'DELETE'),

                  const BasicButton(route: '/update_book', title: 'UPDATE'),

                  const BasicButton(route: '/read_book', title: 'READ'),
                ]
            )
        )
    );
  }
}