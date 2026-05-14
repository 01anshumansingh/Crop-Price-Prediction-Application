class AgriTranslator {
  static final Map<String, Map<String, String>> _data = {
    'en': {
      'home_title': 'AgriPredict Pro',
      'farmer_mode': 'Farmer Mode',
      'govt_mode': 'Official Mode',
      'select_crop': 'Select Crop',
      'select_state': 'Select State',
      'select_month': 'Select Month',
      'predict_btn': 'Run Smart Analysis',
      'res_title': 'Market Analysis',
      'Current': 'Current Weather',
      'October': 'October (Sowing)',
      'January': 'January (Peak)',
      'June': 'June (Harvest)',
      // Crops
      'Wheat': 'Wheat', 'Rice': 'Rice', 'Cotton': 'Cotton', 'Sugarcane': 'Sugarcane',
      'Mustard': 'Mustard', 'Maize': 'Maize', 'Soybean': 'Soybean', 'Groundnut': 'Groundnut',
      'Potato': 'Potato', 'Onion': 'Onion', 'Jute': 'Jute', 'Tobacco': 'Tobacco',
      'Tea': 'Tea', 'Coffee': 'Coffee', 'Turmeric': 'Turmeric',
      // States
      'Uttar Pradesh': 'Uttar Pradesh', 'Maharashtra': 'Maharashtra', 'Rajasthan': 'Rajasthan',
      'Punjab': 'Punjab', 'Gujarat': 'Gujarat', 'Karnataka': 'Karnataka', 'Tamil Nadu': 'Tamil Nadu',
      'Bihar': 'Bihar', 'Madhya Pradesh': 'Madhya Pradesh', 'West Bengal': 'West Bengal',
      'Haryana': 'Haryana', 'Andhra Pradesh': 'Andhra Pradesh', 'Telangana': 'Telangana',
      'Odisha': 'Odisha', 'Chhattisgarh': 'Chhattisgarh',
    },
    'hi': {
      'home_title': 'एग्री-प्रेडिक्ट प्रो',
      'farmer_mode': 'किसान मोड',
      'govt_mode': 'सरकारी मोड',
      'select_crop': 'फसल चुनें',
      'select_state': 'राज्य चुनें',
      'select_month': 'महीना चुनें',
      'predict_btn': 'स्मार्ट विश्लेषण करें',
      'res_title': 'बाजार विश्लेषण',
      'Current': 'वर्तमान मौसम',
      'October': 'अक्टूबर',
      'January': 'जनवरी',
      'June': 'जून',
      // Crops
      'Wheat': 'गेहूं', 'Rice': 'चावल', 'Cotton': 'कपास', 'Sugarcane': 'गन्ना',
      'Mustard': 'सरसों', 'Maize': 'मक्का', 'Soybean': 'सोयाबीन', 'Groundnut': 'मूंगफली',
      'Potato': 'आलू', 'Onion': 'प्याज', 'Jute': 'जूट', 'Tobacco': 'तंबाकू',
      'Tea': 'चाय', 'Coffee': 'कॉफी', 'Turmeric': 'हल्दी',
      // States
      'Uttar Pradesh': 'उत्तर प्रदेश', 'Maharashtra': 'महाराष्ट्र', 'Rajasthan': 'राजस्थान',
      'Punjab': 'पंजाब', 'Gujarat': 'गुजरात', 'Karnataka': 'कर्नाटक', 'Tamil Nadu': 'तमिलनाडु',
      'Bihar': 'बिहार', 'Madhya Pradesh': 'मध्य प्रदेश', 'West Bengal': 'पश्चिम बंगाल',
      'Haryana': 'हरियाणा', 'Andhra Pradesh': 'आंध्र प्रदेश', 'Telangana': 'तेलंगाना',
      'Odisha': 'ओडिशा', 'Chhattisgarh': 'छत्तीसगढ़',
    }
  };

  static String t(String key, String lang) {
    return _data[lang]?[key] ?? key;
  }
}