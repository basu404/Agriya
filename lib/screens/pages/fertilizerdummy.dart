// lib/data/fertilizer_dummy_data.dart

class CropInfo {
  final String cropName;
  final List<Fertilizer> fertilizers;
  final List<Pesticide> pesticides;

  CropInfo({
    required this.cropName,
    required this.fertilizers,
    required this.pesticides,
  });
}

class Fertilizer {
  final String name;
  final double amount;
  final double cost;

  Fertilizer({
    required this.name,
    required this.amount,
    required this.cost,
  });
}

class Pesticide {
  final String name;
  final double amount;
  final double cost;

  Pesticide({
    required this.name,
    required this.amount,
    required this.cost,
  });
}

// Sample Data
final List<CropInfo> dummyData = [
  CropInfo(
    cropName: 'Wheat',
    fertilizers: [
      Fertilizer(name: 'Urea', amount: 50, cost: 500),
      Fertilizer(name: 'DAP', amount: 40, cost: 400),
    ],
    pesticides: [
      Pesticide(name: 'Roundup', amount: 2, cost: 200),
      Pesticide(name: 'Insecticide A', amount: 1, cost: 150),
    ],
  ),
  CropInfo(
    cropName: 'Rice',
    fertilizers: [
      Fertilizer(name: 'Urea', amount: 60, cost: 600),
      Fertilizer(name: 'NPK', amount: 50, cost: 500),
    ],
    pesticides: [
      Pesticide(name: 'Pesticide B', amount: 3, cost: 250),
      Pesticide(name: 'Herbicide C', amount: 1.5, cost: 180),
    ],
  ),
  CropInfo(
    cropName: 'Corn',
    fertilizers: [
      Fertilizer(name: 'Ammonium Nitrate', amount: 45, cost: 450),
      Fertilizer(name: 'Superphosphate', amount: 35, cost: 350),
    ],
    pesticides: [
      Pesticide(name: 'Insecticide B', amount: 2, cost: 200),
      Pesticide(name: 'Fungicide D', amount: 1, cost: 120),
    ],
  ),
  CropInfo(
    cropName: 'Soybean',
    fertilizers: [
      Fertilizer(name: 'Urea', amount: 55, cost: 550),
      Fertilizer(name: 'Potassium Chloride', amount: 30, cost: 300),
    ],
    pesticides: [
      Pesticide(name: 'Herbicide E', amount: 2.5, cost: 220),
      Pesticide(name: 'Pesticide F', amount: 1.2, cost: 170),
    ],
  ),
  CropInfo(
    cropName: 'Barley',
    fertilizers: [
      Fertilizer(name: 'NPK', amount: 40, cost: 400),
      Fertilizer(name: 'Calcium Nitrate', amount: 25, cost: 250),
    ],
    pesticides: [
      Pesticide(name: 'Insecticide G', amount: 1.5, cost: 180),
      Pesticide(name: 'Herbicide H', amount: 1, cost: 150),
    ],
  ),
  CropInfo(
    cropName: 'Oats',
    fertilizers: [
      Fertilizer(name: 'Ammonium Sulfate', amount: 50, cost: 500),
      Fertilizer(name: 'DAP', amount: 30, cost: 300),
    ],
    pesticides: [
      Pesticide(name: 'Pesticide I', amount: 2, cost: 200),
      Pesticide(name: 'Herbicide J', amount: 1, cost: 160),
    ],
  ),
  CropInfo(
    cropName: 'Potato',
    fertilizers: [
      Fertilizer(name: 'Urea', amount: 60, cost: 600),
      Fertilizer(name: 'NPK', amount: 45, cost: 450),
    ],
    pesticides: [
      Pesticide(name: 'Insecticide K', amount: 2, cost: 220),
      Pesticide(name: 'Fungicide L', amount: 1, cost: 200),
    ],
  ),
  CropInfo(
    cropName: 'Tomato',
    fertilizers: [
      Fertilizer(name: 'Calcium Nitrate', amount: 40, cost: 400),
      Fertilizer(name: 'Urea', amount: 35, cost: 350),
    ],
    pesticides: [
      Pesticide(name: 'Pesticide M', amount: 1.5, cost: 170),
      Pesticide(name: 'Herbicide N', amount: 1, cost: 140),
    ],
  ),
  CropInfo(
    cropName: 'Carrot',
    fertilizers: [
      Fertilizer(name: 'Superphosphate', amount: 30, cost: 300),
      Fertilizer(name: 'Urea', amount: 25, cost: 250),
    ],
    pesticides: [
      Pesticide(name: 'Herbicide O', amount: 1, cost: 150),
      Pesticide(name: 'Pesticide P', amount: 0.8, cost: 120),
    ],
  ),
  CropInfo(
    cropName: 'Cucumber',
    fertilizers: [
      Fertilizer(name: 'NPK', amount: 50, cost: 500),
      Fertilizer(name: 'Ammonium Nitrate', amount: 20, cost: 200),
    ],
    pesticides: [
      Pesticide(name: 'Pesticide Q', amount: 1, cost: 140),
      Pesticide(name: 'Herbicide R', amount: 0.5, cost: 110),
    ],
  ),
  CropInfo(
    cropName: 'Lettuce',
    fertilizers: [
      Fertilizer(name: 'Urea', amount: 45, cost: 450),
      Fertilizer(name: 'Calcium Nitrate', amount: 30, cost: 300),
    ],
    pesticides: [
      Pesticide(name: 'Pesticide S', amount: 1, cost: 160),
      Pesticide(name: 'Herbicide T', amount: 0.7, cost: 130),
    ],
  ),
];
