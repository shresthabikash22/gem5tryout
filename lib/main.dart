import 'package:flutter/material.dart';

void main() {
  runApp(MeasuresConverterApp());
}

class MeasuresConverterApp extends StatelessWidget {
  const MeasuresConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Measures Converter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: MeasuresConverterScreen(),
    );
  }
}

class MeasuresConverterScreen extends StatefulWidget {
  const MeasuresConverterScreen({super.key});

  @override
  _MeasuresConverterScreenState createState() => _MeasuresConverterScreenState();
}

class _MeasuresConverterScreenState extends State<MeasuresConverterScreen> {
  final TextEditingController _valueController = TextEditingController(text: '1');
  String _fromUnit = 'meters';
  String _toUnit = 'feet';
  String _result = '1.0 meters are 3.281 feet'; // Initial result for 1 meter to feet

  // Conversion factors (to meters)
  final Map<String, double> _conversionFactors = {
    'meters': 1.0,
    'feet': 0.3048,
    'inches': 0.0254,
    'centimeters': 0.01,
    'kilometers': 1000.0,
    'miles': 1609.34,
    'yards': 0.9144,
  };

  @override
  void initState() {
    super.initState();
    // No listener needed since conversion only happens on button press
  }

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }

  void _convert() {
    if (_valueController.text.isEmpty) {
      setState(() {
        _result = 'Please enter a value';
      });
      return;
    }

    try {
      double value = double.parse(_valueController.text);
      
      // Convert to meters first, then to target unit
      double valueInMeters = value * _conversionFactors[_fromUnit]!;
      double convertedValue = valueInMeters / _conversionFactors[_toUnit]!;
      
      setState(() {
        _result = '${value.toStringAsFixed(1)} $_fromUnit are ${convertedValue.toStringAsFixed(3)} $_toUnit';
      });
    } catch (e) {
      setState(() {
        _result = 'Invalid input';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Measures Converter'),
        backgroundColor: Colors.blue[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              'Value',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 8),
            
            // Value input field
            TextField(
              controller: _valueController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              ),
              style: TextStyle(fontSize: 16),
              onChanged: (value) {
                setState(() {
                  _result = 'Press Convert to see result';
                });
              },
            ),
            SizedBox(height: 20),
            
            // From unit dropdown
            Text(
              'From',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _fromUnit,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              items: _conversionFactors.keys.map((String unit) {
                return DropdownMenuItem<String>(
                  value: unit,
                  child: Text(
                    unit,
                    style: TextStyle(fontSize: 16),
                  ),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _fromUnit = newValue!;
                  _result = 'Press Convert to see result';
                });
              },
            ),
            SizedBox(height: 20),
            
            // To unit dropdown
            Text(
              'To',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _toUnit,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              items: _conversionFactors.keys.map((String unit) {
                return DropdownMenuItem<String>(
                  value: unit,
                  child: Text(
                    unit,
                    style: TextStyle(fontSize: 16),
                  ),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _toUnit = newValue!;
                  _result = 'Press Convert to see result';
                });
              },
            ),
            SizedBox(height: 30),
            
            // Convert button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _convert,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[700],
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: Text(
                  'Convert',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            
            // Result display
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Text(
                _result,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[800],
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}