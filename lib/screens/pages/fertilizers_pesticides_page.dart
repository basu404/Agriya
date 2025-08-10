import 'package:flutter/material.dart';
import 'package:sihproject/screens/pages/fertilizerdummy.dart';

class FertilizersPesticidesPage extends StatefulWidget {
  const FertilizersPesticidesPage({super.key});

  @override
  _FertilizersPesticidesPageState createState() =>
      _FertilizersPesticidesPageState();
}

class _FertilizersPesticidesPageState extends State<FertilizersPesticidesPage> {
  final TextEditingController _cropController = TextEditingController();
  CropInfo? _selectedCrop;
  String? _selectedCropName;
  List<String> _cropNames = [];

  @override
  void initState() {
    super.initState();
    _cropNames = dummyData.map((crop) => crop.cropName).toList();
  }

  void _searchCrop() {
    final cropName = _selectedCropName ?? '';
    final crop = dummyData.firstWhere(
      (crop) => crop.cropName.toLowerCase() == cropName.toLowerCase(),
      orElse: () => CropInfo(
        cropName: 'Not Found',
        fertilizers: [],
        pesticides: [],
      ),
    );

    setState(() {
      if (crop.cropName == 'Not Found') {
        _selectedCrop = null;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Crop not found'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        _selectedCrop = crop;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fertilizers and Pesticides'),
        backgroundColor: Colors.green[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: _selectedCropName,
              hint: const Text('Select crop'),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedCropName = newValue;
                  _searchCrop();
                });
              },
              items:
                  _cropNames.map<DropdownMenuItem<String>>((String cropName) {
                return DropdownMenuItem<String>(
                  value: cropName,
                  child: Text(cropName),
                );
              }).toList(),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _searchCrop,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                textStyle: const TextStyle(fontSize: 16),
              ),
              child: const Text('Search Crop'),
            ),
            const SizedBox(height: 16),
            if (_selectedCrop != null)
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_selectedCrop!.cropName != 'Not Found') ...[
                        Card(
                          elevation: 5,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Fertilizers for ${_selectedCrop!.cropName}:',
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 8),
                                // Wrap the DataTable in a horizontal SingleChildScrollView
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: DataTable(
                                    columnSpacing:
                                        10, // Reduced space between columns
                                    columns: const [
                                      DataColumn(label: Text('Name')),
                                      DataColumn(label: Text('Amount')),
                                      DataColumn(label: Text('Cost')),
                                    ],
                                    rows: _selectedCrop!.fertilizers
                                        .map((fertilizer) {
                                      return DataRow(
                                        cells: [
                                          DataCell(
                                            Padding(
                                              padding: const EdgeInsets
                                                  .symmetric(
                                                  vertical: 4.0,
                                                  horizontal:
                                                      8.0), // Adjust padding inside cells
                                              child: ConstrainedBox(
                                                constraints:
                                                    const BoxConstraints(
                                                  maxWidth:
                                                      160, // Adjust width as needed
                                                ),
                                                child: Text(
                                                  fertilizer.name,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          DataCell(
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 4.0,
                                                      horizontal: 8.0),
                                              child: Text(
                                                  '${fertilizer.amount} kg'),
                                            ),
                                          ),
                                          DataCell(
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 4.0,
                                                      horizontal: 8.0),
                                              child:
                                                  Text('₹${fertilizer.cost}'),
                                            ),
                                          ),
                                        ],
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Card(
                          elevation: 5,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Pesticides for ${_selectedCrop!.cropName}:',
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 8),
                                // Wrap the DataTable in a horizontal SingleChildScrollView
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: DataTable(
                                    columnSpacing:
                                        10, // Reduced space between columns
                                    columns: const [
                                      DataColumn(label: Text('Name')),
                                      DataColumn(label: Text('Amount')),
                                      DataColumn(label: Text('Cost')),
                                    ],
                                    rows: _selectedCrop!.pesticides
                                        .map((pesticide) {
                                      return DataRow(
                                        cells: [
                                          DataCell(
                                            Padding(
                                              padding: const EdgeInsets
                                                  .symmetric(
                                                  vertical: 4.0,
                                                  horizontal:
                                                      8.0), // Adjust padding inside cells
                                              child: ConstrainedBox(
                                                constraints:
                                                    const BoxConstraints(
                                                  maxWidth:
                                                      160, // Adjust width as needed
                                                ),
                                                child: Text(
                                                  pesticide.name,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          DataCell(
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 4.0,
                                                      horizontal: 8.0),
                                              child:
                                                  Text('${pesticide.amount} L'),
                                            ),
                                          ),
                                          DataCell(
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 4.0,
                                                      horizontal: 8.0),
                                              child: Text('₹${pesticide.cost}'),
                                            ),
                                          ),
                                        ],
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ] else ...[
                        const Text('Crop not found'),
                      ],
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
