//import 'cropprice.dart';

class DummyData {
  // Static map to store crop price data by state and crop
  static Map<String, Map<String, double>> cropPrices = {
    'Tamil Nadu': {
      'Bell Pepper': 40.0,
      'Tomato': 30.0,
      'Potato': 30.0,
    },
    // You can add more states and crops here in the future
    // 'Karnataka': {
    //   'Rice': 25.0,
    //   'Wheat': 28.0,
    // },
  };
}

class CropPrice {
  String state;
  String cropName;
  double pricePerKg;

  // Constructor to initialize the state, crop name, and price
  CropPrice({
    required this.state,
    required this.cropName,
    required this.pricePerKg,
  });

  // Method to get a formatted description of the crop price
  String getDescription() {
    return 'Crop: $cropName, State: $state, Price: ₹$pricePerKg per kg';
  }
}
