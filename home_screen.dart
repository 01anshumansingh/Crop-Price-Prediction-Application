import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';
import '../services/api_service.dart';
import 'prediction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  bool _isApiConnected = false;
  bool _isCheckingConnection = true;

  @override
  void initState() {
    super.initState();
    _checkServerStatus();
  }

  // This function checks if your app.py is running
  Future<void> _checkServerStatus() async {
    setState(() => _isCheckingConnection = true);
    final isConnected = await _apiService.checkHealth();
    setState(() {
      _isApiConnected = isConnected;
      _isCheckingConnection = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Access the Language Provider to switch text instantly
    final langProvider = Provider.of<LanguageProvider>(context);
    final isEnglish = langProvider.currentLocale.languageCode == 'en';

    return Scaffold(
      // Extend body to make the gradient cover the status bar
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          // THE LANGUAGE TOGGLE BUTTON
          Container(
            margin: const EdgeInsets.only(right: 16, top: 8),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(20),
            ),
            child: TextButton.icon(
              onPressed: () => langProvider.toggleLanguage(),
              icon: const Icon(Icons.translate, color: Colors.white, size: 20),
              label: Text(
                isEnglish ? 'हिंदी' : 'English',
                style: const TextStyle(
                  color: Colors.white, 
                  fontWeight: FontWeight.bold
                ),
              ),
            ),
          )
        ],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)], // Forest Green to Leaf Green
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App Branding
            const Icon(Icons.eco, size: 100, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              isEnglish ? 'AgriPredict Pro' : 'कृषि-अनुमान प्रो',
              style: const TextStyle(
                fontSize: 32, 
                fontWeight: FontWeight.bold, 
                color: Colors.white,
                letterSpacing: 1.2
              ),
            ),
            Text(
              isEnglish ? 'Smart Price Intelligence' : 'स्मार्ट मूल्य बुद्धिमत्ता',
              style: const TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 60),

            // Server Connection Status Indicator
            _buildStatusIndicator(isEnglish),

            const SizedBox(height: 20),

            // Action Button
            _isCheckingConnection
                ? const CircularProgressIndicator(color: Colors.white)
                : ElevatedButton(
                    onPressed: _isApiConnected
                        ? () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => PredictionScreen()),
                            )
                        : _checkServerStatus, // Retry if offline
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF1B5E20),
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)
                      ),
                      elevation: 10,
                    ),
                    child: Text(
                      _isApiConnected 
                        ? (isEnglish ? 'GET STARTED' : 'शुरू करें')
                        : (isEnglish ? 'RETRY CONNECTION' : 'पुनः प्रयास करें'),
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  // UI Widget to show if the Backend is Online
  Widget _buildStatusIndicator(bool isEng) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _isApiConnected ? Colors.lightBlueAccent : Colors.redAccent,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          _isApiConnected 
            ? (isEng ? "Server Online" : "सर्वर ऑनलाइन") 
            : (isEng ? "Server Offline" : "सर्वर ऑफ़लाइन"),
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }
}