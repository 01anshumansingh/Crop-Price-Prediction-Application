from flask import Flask, request, jsonify
from flask_cors import CORS
import joblib
import pandas as pd
import numpy as np

app = Flask(__name__)
CORS(app) # Required for Flutter Web connectivity

# Load your ML Model
try:
    model = joblib.load('unified_model.joblib')
except Exception as e:
    model = None

@app.route('/predict', methods=['POST'])
def predict():
    try:
        data = request.get_json()
        
        crop = data.get('crop', 'Wheat')
        state = data.get('state', 'Punjab')
        month = data.get('month', 'January')
        msp_val = float(data.get('msp', 2000.0))
        
        if month in ['June', 'July', 'August', 'September']:
            season = 'Kharif'
        elif month in ['October', 'November', 'December', 'January', 'February', 'March']:
            season = 'Rabi'
        else:
            season = 'Zaid'

        # The 15-column fix
        input_data = {
            'crop': crop, 'state': state, 'month': month, 'season': season,
            'msp': msp_val, 'previous_month_price': msp_val * 0.97, 
            'rainfall': 120.0 if season == 'Kharif' else 30.0,
            'humidity': 75.0 if season == 'Kharif' else 40.0,
            'temperature': 28.0 if season == 'Kharif' else 18.0,
            'fuel_price': 96.2, 'supply_volume': 5000.0, 'demand_index': 1.15,
            'month_sin': 0.5, 'month_cos': 0.8, 'is_holiday': 0
        }

        input_df = pd.DataFrame([input_data])

        if model:
            prediction = float(model.predict(input_df)[0])
        else:
            prediction = msp_val * 1.12 

        return jsonify({
            "success": True,
            "prediction": round(prediction, 2),
            "metadata": {"city": state, "temp": f"{input_data['temperature']}°C", "season": season}
        })

    except Exception as e:
        print(f"Prediction Error: {e}")
        return jsonify({"success": False, "error": str(e), "prediction": 0.0}), 500

if __name__ == '__main__':
    # host='0.0.0.0' is critical for web apps
    app.run(debug=True, host='0.0.0.0', port=5000)