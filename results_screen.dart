import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';
import '../services/translator.dart';

class ResultsScreen extends StatelessWidget {
  final Map<String, dynamic> resultData;
  final Map<String, dynamic> originalInput;

  const ResultsScreen({super.key, required this.resultData, required this.originalInput});

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<LanguageProvider>(context).currentLocale.languageCode;
    
    // THE PROPER FIX: robustly parse both prediction and MSP
    // Change these lines in your ResultsScreen build method:
    final double predictedPrice = double.tryParse(resultData['prediction']?.toString() ?? '0.0') ?? 0.0;

    final double msp = double.tryParse(originalInput['msp']?.toString() ?? '0.0') ?? 0.0;
    
    final String crop = originalInput['crop'] ?? 'Crop';
    final String city = resultData['metadata']?['city'] ?? 'Market';
    final String temp = resultData['metadata']?['temp'] ?? '--';

    final bool shouldSell = predictedPrice > msp;
    final Color recColor = shouldSell ? Colors.green[700]! : Colors.orange[800]!;
    
    final String recommendation = lang == 'hi' 
        ? (shouldSell ? "सुझाव: खुले बाजार में बेचें" : "सुझाव: रोक कर रखें / न्यूनतम समर्थन मूल्य पर बेचें")
        : (shouldSell ? "ACTION: SELL IN OPEN MARKET" : "ACTION: HOLD OR SELL AT MSP");

    return Scaffold(
      appBar: AppBar(
        title: Text(AgriTranslator.t('res_title', lang)),
        backgroundColor: Colors.green[700],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(AgriTranslator.t(crop, lang), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    // If this still shows 0, the problem is in api_service.dart or app.py
                    Text("₹$predictedPrice", style: TextStyle(fontSize: 40, color: Colors.green[800], fontWeight: FontWeight.bold)),
                    const Text("Estimated Market Price", style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
              decoration: BoxDecoration(
                color: recColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: recColor, width: 2),
              ),
              child: Text(recommendation, textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: recColor)),
            ),
            const SizedBox(height: 30),
            const Text("Market vs MSP Comparison", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            SizedBox(
              height: 220,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: (predictedPrice > msp ? predictedPrice : msp) + 500,
                  barGroups: [
                    BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: msp, color: Colors.orange, width: 35)]),
                    BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: predictedPrice, color: Colors.green, width: 35)]),
                  ],
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) => Text(value == 0 ? 'MSP' : 'Market'),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _infoTile(Icons.location_on, city, "Region"),
                _infoTile(Icons.wb_sunny, temp, "Temp"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String val, String label) {
    return Column(children: [Icon(icon, color: Colors.green), Text(val, style: const TextStyle(fontWeight: FontWeight.bold)), Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey))]);
  }
}