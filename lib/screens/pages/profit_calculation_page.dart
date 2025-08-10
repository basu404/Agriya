import 'package:sihproject/screens/pages/dumy.dart';
import 'package:flutter/material.dart';

class ProfitCalculationPage extends StatefulWidget {
  const ProfitCalculationPage({super.key});

  @override
  State<ProfitCalculationPage> createState() => _ProfitCalculationPageState();
}

class _ProfitCalculationPageState extends State<ProfitCalculationPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _productionController = TextEditingController();
  final TextEditingController _inputCostsController = TextEditingController();
  final TextEditingController _laborCostsController = TextEditingController();
  final TextEditingController _transportCostsController =
      TextEditingController();
  final TextEditingController _operationalCostsController =
      TextEditingController();

  String _selectedCrop = 'Potato'; // Default selection for crop
  String _selectedState = 'Tamil Nadu'; // Default selection for state

  String _result = '';
  double _pricePerKg =
      0.0; // To hold the current price per kg based on selection
  bool _showResult = false; // To control result animation

  AnimationController? _controller;
  Animation<double>? _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _pricePerKg = getPriceForCrop(_selectedState, _selectedCrop);

    // Initialize animation controller
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller!,
      curve: Curves.easeIn,
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    _productionController.dispose();
    _inputCostsController.dispose();
    _laborCostsController.dispose();
    _transportCostsController.dispose();
    _operationalCostsController.dispose();
    super.dispose();
  }

  // Method to get price for the selected state and crop
  double getPriceForCrop(String state, String cropName) {
    if (DummyData.cropPrices.containsKey(state)) {
      var crops = DummyData.cropPrices[state];
      if (crops != null && crops.containsKey(cropName)) {
        return crops[cropName]!;
      }
    }
    return 0.0; // Return 0 if the state or crop is not found
  }

  void _calculateProfit() {
    double production = double.tryParse(_productionController.text) ?? 0;

    double inputCosts = double.tryParse(_inputCostsController.text) ?? 0;
    double laborCosts = double.tryParse(_laborCostsController.text) ?? 0;
    double transportCosts =
        double.tryParse(_transportCostsController.text) ?? 0;
    double operationalCosts =
        double.tryParse(_operationalCostsController.text) ?? 0;

    double totalCosts =
        inputCosts + laborCosts + transportCosts + operationalCosts;

    double pricePerKg = _pricePerKg;

    double revenue = pricePerKg * production;
    double profit = revenue - totalCosts;
    double profitMargin = (profit / revenue) * 100;
    double breakEvenProduction = totalCosts / pricePerKg;

    setState(() {
      _result = '''
      Revenue: ₹$revenue
      Total Costs: ₹$totalCosts
      Profit: ₹$profit
      Profit Margin: ${profitMargin.toStringAsFixed(2)}%
      Break-Even Production: ${breakEvenProduction.toStringAsFixed(2)} kg
      ''';
      _showResult = true;
    });
    _controller!.forward();
  }

  void _updatePrice() {
    setState(() {
      _pricePerKg = getPriceForCrop(_selectedState, _selectedCrop);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profit Calculation',
          style: TextStyle(fontFamily: 'Raleway', fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
      ),
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              // State Dropdown
              _buildDropdown(
                'Select State',
                _selectedState,
                <String>['Tamil Nadu'],
                (String? newValue) {
                  setState(() {
                    _selectedState = newValue!;
                    _updatePrice();
                  });
                },
              ),
              const SizedBox(height: 16),
              // Crop Dropdown
              _buildDropdown(
                'Select Crop',
                _selectedCrop,
                DummyData.cropPrices[_selectedState]!.keys.toList(),
                (String? newValue) {
                  setState(() {
                    _selectedCrop = newValue!;
                    _updatePrice();
                  });
                },
              ),
              const SizedBox(height: 16),
              // Price Display
              _buildInfoCard('Mandi Price', '₹$_pricePerKg/kg'),
              const SizedBox(height: 16),
              // Input Fields for Costs
              _buildTextField(_productionController, 'Production (in kg)'),
              _buildTextField(_inputCostsController, 'Input Costs (in ₹)'),
              _buildTextField(_laborCostsController, 'Labor Costs (in ₹)'),
              _buildTextField(
                  _transportCostsController, 'Transport Costs (in ₹)'),
              _buildTextField(
                  _operationalCostsController, 'Operational Costs (in ₹)'),
              const SizedBox(height: 24),
              // Calculate Button
              _buildAnimatedButton(),
              const SizedBox(height: 24),
              // Result Display with Animation
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: _showResult
                    ? FadeTransition(
                        opacity: _fadeAnimation!,
                        child: _buildResultCard(_result),
                      )
                    : Container(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Custom Dropdown Builder
  Widget _buildDropdown(String label, String value, List<String> items,
      ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.deepPurpleAccent, width: 1.5),
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            icon: const Icon(Icons.arrow_drop_down),
            underline: const SizedBox(),
            onChanged: onChanged,
            items: items.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value, style: const TextStyle(fontSize: 16)),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  // Custom Input Text Field Builder
  Widget _buildTextField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(fontSize: 16),
          filled: true,
          fillColor: Colors.grey[200],
          enabledBorder: OutlineInputBorder(
            borderSide:
                const BorderSide(color: Colors.deepPurpleAccent, width: 1.5),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide:
                const BorderSide(color: Colors.deepPurpleAccent, width: 2),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  // Custom Card to Display Mandi Price
  Widget _buildInfoCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.deepPurpleAccent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(
            value,
            style:
                const TextStyle(fontSize: 16, color: Colors.deepPurpleAccent),
          ),
        ],
      ),
    );
  }

  // Animated Calculate Button
  Widget _buildAnimatedButton() {
    return ElevatedButton(
      onPressed: _calculateProfit,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        backgroundColor: Colors.deepPurpleAccent,
        elevation: 6,
        shadowColor: Colors.deepPurpleAccent.withOpacity(0.4),
      ),
      child: const Text(
        'Calculate',
        style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 15, 15, 15)),
      ),
    );
  }

  // Result Display Card with subtle animations
  Widget _buildResultCard(String result) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.deepPurpleAccent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Text(
        result,
        style: const TextStyle(fontSize: 18),
        textAlign: TextAlign.center,
      ),
    );
  }
}
