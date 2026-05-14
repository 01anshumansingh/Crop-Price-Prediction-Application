import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';
import '../services/api_service.dart';
import '../services/translator.dart';
import 'results_screen.dart';

class PredictionScreen extends StatefulWidget {
  const PredictionScreen({super.key});

  @override
  _PredictionScreenState createState() => _PredictionScreenState();
}

class _PredictionScreenState extends State<PredictionScreen> {
  final ApiService _apiService = ApiService();
  bool isGovtMode = false;
  String selectedMonth = "Current";
  String? selectedCrop;
  String? selectedState;
  double msp = 2000.0;

  // The Power-15 Lists
  final List<String> crops = [
    'Wheat', 'Rice', 'Cotton', 'Sugarcane', 'Mustard', 'Maize', 'Soybean', 
    'Groundnut', 'Potato', 'Onion', 'Jute', 'Tobacco', 'Tea', 'Coffee', 'Turmeric'
  ];

  final List<String> states = [
    'Uttar Pradesh', 'Maharashtra', 'Rajasthan', 'Punjab', 'Gujarat', 
    'Karnataka', 'Tamil Nadu', 'Bihar', 'Madhya Pradesh', 'West Bengal', 
    'Haryana', 'Andhra Pradesh', 'Telangana', 'Odisha', 'Chhattisgarh'
  ];

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<LanguageProvider>(context).currentLocale.languageCode;
    final primaryColor = isGovtMode ? Colors.indigo[700]! : Colors.green[700]!;

    return Scaffold(
      appBar: AppBar(
      title: Text(AgriTranslator.t('AgriPredict Pro आपकी फसल का सही दाम ', lang)),
      backgroundColor: primaryColor,
      elevation: 0,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 10),
          child: TextButton(
            onPressed: () {
              final newLang = lang == 'en' ? 'hi' : 'en';
              Provider.of<LanguageProvider>(context, listen: false)
                  .changeLanguage(newLang);
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white, width: 1),
            ),
            child: Text(
              lang == 'en' ? "हिन्दी" : "ENG",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            colors: [primaryColor, Colors.white],
            stops: const [0.0, 0.3],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // MODE TOGGLE CARD
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                elevation: 4,
                child: SwitchListTile(
                  secondary: Icon(isGovtMode ? Icons.account_balance : Icons.agriculture, color: primaryColor),
                  title: Text(AgriTranslator.t(isGovtMode ? 'govt mode' : 'farmer mode', lang), 
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                  value: isGovtMode,
                  activeColor:  Colors.indigo,
                  onChanged: (val) => setState(() => isGovtMode = val),
                ),
              ),
              const SizedBox(height: 25),

              // MAIN FORM CARD
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: Column(
                  children: [
                    _buildDropdown(AgriTranslator.t('Select Crop/फसल', lang), selectedCrop, crops, lang, (v) => setState(() => selectedCrop = v)),
                    _buildDropdown(AgriTranslator.t('Select State/राज्य', lang), selectedState, states, lang, (v) => setState(() => selectedState = v)),
                    
                    DropdownButtonFormField<String>(
                      value: selectedMonth,
                      decoration: InputDecoration(
                        labelText: AgriTranslator.t('Select Month/महीना', lang),
                        prefixIcon: const Icon(Icons.calendar_month),
                      ),
                      items: ["Current", "June", "October", "January"].map((m) => 
                        DropdownMenuItem(value: m, child: Text(AgriTranslator.t(m, lang)))).toList(),
                      onChanged: (v) => setState(() => selectedMonth = v!),
                    ),

                    if (isGovtMode) ...[
                      const SizedBox(height: 20),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: AgriTranslator.t('MSP/मार्केट निर्धारित मूल्य', lang),
                          border: const OutlineInputBorder(),
                          prefixIcon: const Icon(Icons.currency_rupee),
                        ),
                        keyboardType: TextInputType.number,
                        initialValue: "2000",
                        onChanged: (v) => msp = double.tryParse(v) ?? 2000.0,
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 40),
              
              // ANALYSIS BUTTON
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 5,
                  ),
                  onPressed: () => _handlePrediction(lang),
                  child: Text(
                    AgriTranslator.t('PREDICT/पूर्वानुमान', lang),
                    style: const TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, String? value, List<String> items, String lang, Function(String?) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
        items: items.map((i) => DropdownMenuItem(value: i, child: Text(AgriTranslator.t(i, lang)))).toList(),
        onChanged: onChanged,
      ),
    );
  }

  void _handlePrediction(String lang) async {
  if (selectedCrop == null || selectedState == null) {
    return; // Add a SnackBar here later for alerts
  }

  // 1. Show a loading indicator
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => const Center(child: CircularProgressIndicator()),
  );

  final input = {
    "crop": selectedCrop,
    "state": selectedState,
    "month": selectedMonth,
    "isGovtMode": isGovtMode,
    "msp": msp,
  };

  // 2. Call the API
  final result = await _apiService.predictPrice(input);
  
  // 3. Remove loading indicator
  if (mounted) Navigator.pop(context);

  // 4. Navigate regardless of 'success' key for the demo
  if (result != null) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResultsScreen(
          resultData: result, 
          originalInput: input
        ),
      ),
    );
  }
}
}